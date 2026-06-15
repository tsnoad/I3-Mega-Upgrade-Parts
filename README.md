# Anycubic I3 Mega Upgrades

A collection of a few upgrade and repair parts that are keeping my aging Anycubic I3 Mega in service

## Direct Drive Extruder Mount

![Photo showing the tilted direct drive mount extruder installed on an Anycubic I3 Mega 3d printer](https://github.com/tsnoad/I3-Mega-Upgrade-Parts/raw/refs/heads/master/Images/IMG_0902.jpg)

For a while I've wanted to replace the I3's bowden tube extruder, mainly to be able to print flexible filaments. I don't really want to buy a new stepper motor and extruder of this anchient machine, but some other people have already designed a mount that places the extruder directly above the hot-end. The only problem with this design is that the stepper and filament feed tube will foul the frame of the printer. When I tried this, my z-axis maximum was just 125mm.

The solution I settled on is to tilt the extruder backwards, effectively avoiding the top frame as much as possible. There is still a reduction in printable height, but on my setup I ended up with a z-axis maximum of about 186mm. I strongly advise you check what your printable height will be, rather than just using my number.

![Image rendered by OpenSCAD, showing the tilted direct drive mount extruder mounted to the x-axis carriage](https://github.com/tsnoad/I3-Mega-Upgrade-Parts/raw/refs/heads/master/Images/I3_Mega_Direct_Drive_Mk2.png)

There is an additional trade-off from tilting the extruder: the short length of PTFE tube from the extruder now has a bend in it. This will likely introduce back in some of the slop/bowden-tube properties that we're trying to eliminate. But hey, 40mm is better than about 400mm.

Oh, and P.S, If you use input shaping, don't forget to re-calibrate after you add a few hundred grams of mass to the x-carriage.

<!-- ### Example: [Cylinders](https://github.com/tsnoad/OpenSCAD-Helper-Library/blob/master/examples/cylinders.scad)
 -->
![Image showing a comparison of z-axis clearance of extruder mounts. left: stock bowden extruder; center: tilted direct drive mount extruder; right vertical direct drive mount extruder with limited z-clearance](https://github.com/tsnoad/I3-Mega-Upgrade-Parts/raw/refs/heads/master/Images/I3_Mega_Direct_Drive_Comparison.png)

Above: *Comparison of z-axis clearance.* left: *stock bowden extruder;* center: *tilted direct drive mount extruder;* right: *vertical direct drive mount extruder with limited z-clearance*

### Printing the STLs

STL files can be found in the [STL Files](https://github.com/tsnoad/I3-Mega-Upgrade-Parts/tree/master/STL%20Files) folder, or under releases. The STL files are optimised for 0.4mm nozzle. I had some trouble with layer adhesion, so created an STL with an in-build brim that doesn't block any of the screw holes. Finally, I recommend printing this in PETG or something slightly more heat-tolerant than PLA. My PLA-printed prototype managed to last at least long enough to print the PETG version, but I wouldn't trust it for much longer.

### Source Code

OpenSCAD source code is included in the repo, and is *mostly* not a mess... This project also depends on my [OpenSCAD-Helper-Library](https://github.com/tsnoad/OpenSCAD-Helper-Library).

## Licence

[![License: CC BY 4.0](https://img.shields.io/badge/License-CC_BY_4.0-lightgrey.svg)](https://creativecommons.org/licenses/by/4.0/)


