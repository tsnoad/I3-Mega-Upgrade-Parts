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


## Mount for Klipper Secondary MCU (Arduino pro micro + ENS160AHT2x / AHT10 temp sensor)

STL files are here: [STL Files](https://github.com/tsnoad/I3-Mega-Upgrade-Parts/tree/master/Klipper%20Secondary%20MCU%20Mount%20-%20Arduino%20Pro%20Micro/STL%20Files)

This is a simple mount for secondary MCU for Klipper. It allows mounting of an Arduino pro micro, a temperature sensor (either a AHT10 or an ENS160+AHT21x), and has provision for a cable running to a neopixel strip. This repo also includes a simple holder for a strip of 10 WS2812 Neopixel LEDs.

The secondary MCU is needed to add a neopixel to Klipper, in my case I wanted to add a LED status bar to the front of my printer enclosure.

Note: if you use the ENS160+AHT2x version, Klipper is not able to read AQI, TVOC, etc from the ENS160 sensor, so really it only shows up as an AHT21 in Klipper. I only used this sensor because I had a spare... Hopefully support will be added to Klipper at some point in the future.

### Setting up Secondary MCU in Klipper

I'm no expert, so check out this great guide: [Klipper on Arduino Micro (atmega32u4) by Stefan Schmidt](https://www.knallakoff.de/index.php?/archives/23-Klipper-on-Arduino-Micro-atmega32u4.html). I will note that I had to disable a lot of addons (like `CONFIG_WANT_DISPLAYS=n`, `CONFIG_WANT_LIS2DW=n`, etc) to shrink the firmware to fit on the ATMega328's limited memory.

Once the secondary MCU was set up, here's a few of the entries in Klipper's printer.cfg that might be useful. Note: treat these as a guide only, and refer back to the [Klipper Configuration Reference](https://www.klipper3d.org/Config_Reference.html?h=filament#mcu)

```ini
[mcu atmega32u4]
serial: /dev/serial/by-id/usb-Klipper_atmega32u4_12345-if00

[neopixel my_neopixel]
pin: atmega32u4:PD4
chain_count: 10

[temperature_fan case_fan]
#   This configuration is for a fan that is controlled by the case temperature.
#   In this case the fan us powered through a mosfet, allowing PWM control from the MCU
#   Note: the PWM input to the MOSFET is connected to the main MCU (a Raspberry pi in my case)
#   and the I2C pins from the AHT21 sensor are coonnected to the secondary MCU
pin: host:gpio27
min_temp: 0
max_temp: 55
control: pid
pid_kp: 1.0
pid_ki: 0.5
pid_kd: 2.0
max_speed: 1.0
min_speed: 0.2
off_below: 0.3
sensor_type: AHT10
#   Also use AHT10 for AHT20 and AHT21 sensors.
i2c_address: 56
#   Default is 56 (0x38). Some AHT10 sensors give the option to use
#   57 (0x39) by moving a resistor.
i2c_mcu: atmega32u4
i2c_bus: twi
i2c_speed: 100000
#   See the "common I2C settings" section for a description of the
#   above parameters.
aht10_report_time: 30
#   Interval in seconds between readings. Default is 30, minimum is 5

###
# If you don't want to use a fan, you should also be able to set up a temperate_sensor
# I haven't tested this config, but since the config is the same as the temperature_fan config, it should work (it's been working for me for a while)
###

#[temperature_sensor case_temperature]
#sensor_type: AHT10
#   Also use AHT10 for AHT20 and AHT21 sensors.
#i2c_address: 56
#   Default is 56 (0x38). Some AHT10 sensors give the option to use
#   57 (0x39) by moving a resistor.
#i2c_mcu: atmega32u4
#i2c_bus: twi
#i2c_software_scl_pin: atmega32u4:PD0
#i2c_software_sda_pin: atmega32u4:PD1
#i2c_speed: 100000
#   See the "common I2C settings" section for a description of the
#   above parameters.
#aht10_report_time: 30
#   Interval in seconds between readings. Default is 30, minimum is 5
```

### Klipper Macro for Neopixel Progress Bar

```ini
```

## Licence

[![License: CC BY 4.0](https://img.shields.io/badge/License-CC_BY_4.0-lightgrey.svg)](https://creativecommons.org/licenses/by/4.0/)


