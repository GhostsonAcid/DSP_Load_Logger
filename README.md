# DSP Load Logger
 
"DSP Load Logger" _(DSP_Load_Logger.lua)_ is a Lua script for Ardour 9.10+ (and Harrison Mixbus) that will log DSP load (0-100%) about once per second in a .tsv file saved in whatever project folder belonging to the project it's being run it.

This script is very convenient to reliably and accurately compare different systems (e.g. different CPUs) and their ability to handle certain project loads.

Here is an example of a generated log file:

![DSP Load Logger, Log Example 1](https://github.com/GhostsonAcid/DSP_Load_Logger_GitHub/blob/main/Images/DSP%20Load%20Logger%2C%20Log%20Example%201.png)

--------------------------------------------------

Please note that DSP Load Logger is an _Editor Hook_ script, meaning it is automatically triggered when a certain action occurs, in this case when you hit play (i.e. roll the transport).
Thus, if you don't want to create a million .tsv files in your project folder, please remove it via the "Script Manager" menu in Ardour when it is not needed! This:

![Ardour 9 Script Manager Image 1](https://github.com/GhostsonAcid/DSP_Load_Logger_GitHub/blob/main/Images/Ardour%209%20Script%20Manager%20Image%201.png)

--------------------------------------------------

## Installation

Simply [download the script](https://github.com/GhostsonAcid/DSP_Load_Logger_GitHub/blob/main/DSP%20Load%20Logger.lua), and then do the following based on your OS:

### GNU/Linux:

1. Navigate to the $HOME/.config/ardour9/scripts folder.
2. Place DSP_Load_Logger.lua in that scripts folder.
3. _(continues below...)_

### macOS/Mac OS X:

1. Open a Finder window, press cmd-shift-G, and type-in: ~/Library/Preferences/Ardour9/scripts/
2. Place DSP_Load_Logger.lua in that scripts folder.
3. _(continues below...)_

### Windows:

1. Navigate to the %localappdata%\ardour9\scripts folder.
2. Place DSP_Load_Logger.lua in that scripts folder.
3. _(continues below...)_

### _Continued steps for all systems:_

3. Open Ardour and go to _Edit → Lua Scripts → Script Manager._
4. Select the "Action Hooks" tab at the top, then click "New Hook" at the bottom-left.
5. Click "Refresh", and then find and select DSP Load Logger in the "Shortcut" drop-down menu.
6. Click "Add" and then close the Script Manager window.

--------------------------------------------------

_~Enjoy!_

_J. K. Lookinland_
