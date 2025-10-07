"""Joystick (branchements sur la gauche, de haut en bas) : blanc, orange, bleu, jaune, vert.
Carte (micro-usb à gauche, de haut en bas et gauche à droite) : blanc GND (3), orange 3V3 (5), bleu GP28 (7), jaune GP27 (9), vert GP26 (10)
"""

# CODE :

from machine import ADC, Pin  
import time

xValue = ADC(28)  # Axe X du joystick
yValue = ADC(27)  # Axe Y du joystick
#zValue = Pin(26, Pin.IN, Pin.PULL_UP)  # Bouton Z (avec résistance de tirage interne)

XM, Xm = 0, 100000  # Valeurs max et min pour X
YM, Ym = 0, 100000  # Valeurs max et min pour Y
#ZM, Zm = 0, 100000  # Valeurs max et min pour Z

while True:
    X = xValue.read_u16()
    Y = yValue.read_u16()
    #Z = zValue.value()
    
    if X > XM:
        XM = X
    if X < Xm:
        Xm = X
    
    if Y > YM:
        YM = Y
    if Y < Ym:
        Ym = Y
    
    #if Z > ZM:
    #    ZM = Z
    #if Z < Zm:
    #    Zm = Z
    
    print(f"X: {X}, Y: {Y} ; Xmin: {Xm}, Xmax: {XM}, Ymin: {Ym}, Ymax: {YM}") #, Zmin: {Zm}, Zmax: {ZM}")
    time.sleep(0.1)