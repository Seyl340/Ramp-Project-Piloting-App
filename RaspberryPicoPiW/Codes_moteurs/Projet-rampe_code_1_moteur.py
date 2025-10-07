from machine import Pin, PWM
import time as t

#jumper -> pas de enb

# Ports moteurs
in3 = Pin(14, Pin.OUT)   # IN3 connecté à GPIO 14
in4 = PWM(Pin(15))   # IN4 connecté à GPIO 15
#enb = PWM(Pin(13))       # ENB connecté à GPIO 13 pour le PWM
#enb.freq(1000)           # Définition de la fréquence PWM à 1 kHz
in4.freq(3000)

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
        moteur_trigo(32768)  # Vitesse 50% (16 bit)
        t.sleep(2)

        moteur_stop(32768)  # Arrêt net
        t.sleep(2)

        moteur_atrigo(32768)  # Vitesse 50%
        t.sleep(2)

        moteur_stop(32768)  # Arrêt net
        t.sleep(2)

except KeyboardInterrupt:
    moteur_stop(32768)
    print("Programme stoppé")
