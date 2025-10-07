"""Joystick (branchements sur la gauche, de haut en bas) : blanc, orange, bleu, jaune, vert.
Carte (micro-usb à gauche, de haut en bas et gauche à droite) : blanc GND (3), orange 3V3 (5), bleu GP28 (7), jaune GP27 (9), vert GP26 (10)
"""
# ==> out 1 et 2 : moteur rotation; out 3 et 4 : moteur élévation

from machine import ADC, Pin, PWM
import time

# === MOTEUR A ===
in1 = Pin(10, Pin.OUT)       # IN1 (sens) -> GPIO 10
in2 = PWM(Pin(11))           # IN2 (PWM) -> GPIO 11
in2.freq(1000)  # 1000 -> + rapide; 30000 -> + lent (minimum 100)

# === MOTEUR B ===
in3 = Pin(14, Pin.OUT)       # IN3 (sens) -> GPIO 14
in4 = PWM(Pin(15))           # IN4 (PWM) -> GPIO 15
in4.freq(100)  # 1000 -> + rapide; 30000 -> + lent (minimum 100)

# === Joystick ===
xValue = ADC(28)  # Axe X → Moteur A
yValue = ADC(27)  # Axe Y → Moteur B
# zValue = Pin(26, Pin.IN, Pin.PULL_UP)  # Bouton (optionnel)

# === Fonctions moteur A ===
def moteurA_trigo(vitesse):
    in1.high()
    in2.duty_u16(vitesse)

def moteurA_atrigo(vitesse):
    in1.low()
    in2.duty_u16(65535 - vitesse)

def moteurA_stop():
    in1.low()
    in2.duty_u16(0)

# === Fonctions moteur B ===
def moteurB_trigo(vitesse):
    in3.high()
    in4.duty_u16(vitesse)

def moteurB_atrigo(vitesse):
    in3.low()
    in4.duty_u16(65535 - vitesse)

def moteurB_stop():
    in3.low()
    in4.duty_u16(0)

# === Boucle principale ===
try:
    while True:
        X = xValue.read_u16()
        Y = yValue.read_u16()

        print("X:", X, "Y:", Y)

        # --- MOTEUR A : Contrôlé par axe X ---
        if X < 20000:
            moteurA_trigo(32768)
        elif X > 50000:
            moteurA_atrigo(32768)
        else:
            moteurA_stop()

        # --- MOTEUR B : Contrôlé par axe Y ---
        if Y < 20000:
            moteurB_trigo(32768)
        elif Y > 50000:
            moteurB_atrigo(32768)
        else:
            moteurB_stop()

        time.sleep(0.1)

except KeyboardInterrupt:
    moteurA_stop()
    moteurB_stop()
    print("Programme stoppé")