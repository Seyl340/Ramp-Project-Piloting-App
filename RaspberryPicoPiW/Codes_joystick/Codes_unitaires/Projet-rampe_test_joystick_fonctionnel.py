"""Joystick (branchements sur la gauche, de haut en bas) : blanc, orange, bleu, jaune, vert.
Carte (micro-usb à gauche, de haut en bas et gauche à droite) : blanc GND (3), orange 3V3 (5), bleu GP28 (7), jaune GP27 (9), vert GP26 (10)
"""

# CODE :

from machine import ADC, Pin  
import time

xValue = ADC(28)  # Axe X du joystick
yValue = ADC(27)  # Axe Y du joystick
zValue = Pin(26, Pin.IN, Pin.PULL_UP)  # Bouton Z (avec résistance de tirage interne)

while True:  
    print("X, Y, Z :", xValue.read_u16(),  ",", yValue.read_u16(), ",", zValue.value())  
    time.sleep(0.1)