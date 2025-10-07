from machine import Pin, PWM
import time as t

# === MOTEUR A ===
in1 = Pin(10, Pin.OUT)       # IN1 connecté à GPIO 10
in2 = PWM(Pin(11))           # IN2 connecté à GPIO 11 (PWM direct)
in2.freq(3000)

# === MOTEUR B ===
in3 = Pin(14, Pin.OUT)       # IN3 connecté à GPIO 14
in4 = PWM(Pin(15))           # IN4 connecté à GPIO 15 (PWM direct)
in4.freq(3000)

# === Fonctions pour MOTEUR A ===

def moteurA_trigo(vitesse):
    print(">>> Moteur A sens trigo :")
    in1.high()
    in2.duty_u16(vitesse)

def moteurA_atrigo(vitesse):
    print(">>> Moteur A sens anti-trigo :")
    in1.low()
    in2.duty_u16(65535 - vitesse)

def moteurA_stop():
    print(">>> Moteur A arrêté :")
    in1.low()
    in2.duty_u16(0)


# === Fonctions pour MOTEUR B ===

def moteurB_trigo(vitesse):
    print(">>> Moteur B sens trigo :")
    in3.high()
    in4.duty_u16(vitesse)

def moteurB_atrigo(vitesse):
    print(">>> Moteur B sens anti-trigo :")
    in3.low()
    in4.duty_u16(65535 - vitesse)

def moteurB_stop():
    print(">>> Moteur B arrêté :")
    in3.low()
    in4.duty_u16(0)


# === Boucle principale ===
try:
    while True:
        moteurA_trigo(32768)
        moteurB_atrigo(32768)
        t.sleep(2)

        moteurA_stop()
        moteurB_stop()
        t.sleep(2)

        moteurA_atrigo(32768)
        moteurB_trigo(32768)
        t.sleep(2)

        moteurA_stop()
        moteurB_stop()
        t.sleep(2)

except KeyboardInterrupt:
    moteurA_stop()
    moteurB_stop()
    print("Programme stoppé")
