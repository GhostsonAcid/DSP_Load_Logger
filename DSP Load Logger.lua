ardour {
  ["type"] = "EditorHook",
  name = "DSP Load Logger",
  author = "Joseph K. Lookinland",
  description = "Logs project DSP load per ~second to a unique .tsv file with each transport run. (2026-10-20)"
}

function signals ()
  return LuaSignal.Set():add ({
    [LuaSignal.LuaTimerDS] = true
  })
end

function factory ()
  local file = nil
  local was_rolling = false
  local timer_ticks = 0

  -- A function to write one transport-position/DSP-load data point/pair:
  local function write_data_point (file)
    local pos = Session:transport_sample()
    local seconds = pos / Session:sample_rate()
    local load = Session:engine():get_dsp_load()

    file:write(string.format(
      "%.3f\t%.9f\n", seconds, load
    ))
    file:flush()
  end

  return function (signal, ref, ...)
    local rolling = Session:transport_rolling()

    if rolling and not was_rolling then -- Check if the transport is now 'freshly' playing...

      local timestamp = os.date("%Y-%m-%d %H-%M-%S") -- Establish the OS wall-clock date and time for this exact capture.
      local base_name = "DSP Load Log for snapshot \"" .. Session:snap_name() .. "\" (" .. timestamp .. ")" -- Establish the 'base name'.

      -- Build the unique .tsv filename:
      local filename = ARDOUR.LuaAPI.build_filename(Session:path(), base_name .. ".tsv")

      -- Create the new file for this transport run:
      file = io.open(filename, "w")
      timer_ticks = 0

      if not file then
        print("DSP Load Logger: Could not open " .. filename .. "!") -- Something went wrong with file creation/opening...
        was_rolling = rolling                                        -- Will print in the Log window.
        return
      end

      -- Write some relevant text at the top of the log file:
      file:write("Ardour Snapshot:\t" .. Session:snap_name() .. "\n")
      file:write("Ardour Project:\t" .. Session:name() .. "\n\n")
      file:write("Project/Snapshot Sample-Rate:\t" .. Session:sample_rate() .. "\n\n")
      file:write("Creation date/time of this data log:\t" .. timestamp .. "\n\n") -- Redundant, but whatever...
      file:write("Transport Position (Sec)\tDSP Load (0-100%)\n")

      print("DSP logger: capture started: " .. filename) -- Print message in the Log window in Ardour.

      -- Capture the initial transport position and DSP load:
      write_data_point(file)
    end

    -- Attempt to sample data approximately once per second while rolling:
    if rolling and file then
      timer_ticks = timer_ticks + 1

      if timer_ticks >= 10 then -- Repeat capturing data after about 10 moments of ~100ms...
        timer_ticks = 0

        write_data_point(file) -- Capture and write the new data...
      end
    end

    -- The transport has stopped; stop writing and close the data file:
    if not rolling and was_rolling then
      if file then
        file:close()
        file = nil
        print("DSP logger: capture stopped.")
      end

      timer_ticks = 0
    end

    was_rolling = rolling
  end
end