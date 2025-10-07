"""
Joystick (branchements sur la gauche, de haut en bas) : GND, VCC, VRx, VRy, SW.
Carte (micro-usb à gauche, de haut en bas et gauche à droite) : VCC (1), GND (3), GP2 (9 (ou 4 de l'autre coté?)), GP26 (11), GP16 (20 (dernier port))

=> (Carte/joystick) : VCC/VCC, GND/GND, VRx/GP2, VRy/GP26, SW/GP16
"""

# CODE :

from machine import Pin, ADC  
import utime

xAxis= ADC(Pin(27))  
yAxis= ADC(Pin(26))  
button = Pin(16, Pin.IN, Pin.PULL_UP)

while True:

    xValue = xAxis.read_u16()  
    yValue = yAxis.read_u16()  
    buttonValue = button.value()

    # Print the raw analog values  
    print("X Value :", xValue,  "Y Value :", yValue, "Button Value :", buttonValue)

    #Add any additional logic or processing here if needed

    utime.sleep(0.1)

# => enregistrer dans carte (analogjoystick.py) => lancer programme
