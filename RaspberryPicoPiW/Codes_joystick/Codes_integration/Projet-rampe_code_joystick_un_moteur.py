"""Joystick (branchements sur la gauche, de haut en bas) : blanc, orange, bleu, jaune, vert.
Carte (micro-usb à gauche, de haut en bas et gauche à droite) : blanc GND (3), orange 3V3 (5), bleu GP28 (7), jaune GP27 (9), vert GP26 (10)
"""

from machine import ADC, Pin  
import time

from machine import Pin, PWM
import time as t

#jumper -> pas de enb

# Ports moteurs
in3 = Pin(14, Pin.OUT)   # IN3 connecté à GPIO 14
in4 = PWM(Pin(15))   # IN4 connecté à GPIO 15
#enb = PWM(Pin(13))       # ENB connecté à GPIO 13 pour le PWM
#enb.freq(1000)           # Définition de la fréquence PWM à 1 kHz
in4.freq(3000)

# Ports joystick
xValue = ADC(28)  # Axe X du joystick
#yValue = ADC(27)  # Axe Y du joystick
#zValue = Pin(26, Pin.IN, Pin.PULL_UP)  # Bouton Z (avec résistance de tirage interne)


## Fonctions moteurs

# Rotation sens trigo
def moteur_trigo(vitesse):
    print(">>> Rotation sens trigo :")
    in3.high()
    in4.duty_u16(vitesse)
    #enb.duty_u16(vitesse)

# Rotation sens anti-trigo
def moteur_atrigo(vitesse):
    print(">>> Rotation sens anti-trigo :")
    in3.low()
    in4.duty_u16(65535-vitesse)
    #enb.duty_u16(vitesse)


# Arrêt moteur avec frein actif
def moteur_stop(vitesse):
    print(">>> Arrêt moteur (frein actif) :")
    in3.low()
    in4.duty_u16(0)
    #enb.duty_u16(vitesse)


# Boucle principale pour tester les moteurs
try:
    while True:
        print("X :", xValue.read_u16())
        X = xValue.read_u16()
        #Y = yValue.read_u16()
        #Z = zValue.read_u16()
        if X < 20000:
            moteur_trigo(32768)  # Vitesse 50% (16 bit)
            #t.sleep(0.1)
        elif X > 50000:
            moteur_atrigo(32768)  # Vitesse 50% (16 bit)
            #t.sleep(0.1)
        else:
            moteur_stop(32768)  # Vitesse 50% (16 bit)
            #t.sleep(0.1)
        """moteur_stop(32768)  # Arrêt net
        t.sleep(2)
        moteur_atrigo(32768)  # Vitesse 50%
        t.sleep(2)
        moteur_stop(32768)  # Arrêt net
        t.sleep(2)"""
          
        time.sleep(0.5)

except KeyboardInterrupt:
    moteur_stop(32768)
    print("Programme stoppé") 