from machine import Pin, PWM
import bluetooth
from ble_simple_peripheral import BLESimplePeripheral
import time

# Configuration des broches pour les moteurs
VERTICAL_MOTOR_PIN1 = 16    # GPIO pin pour le moteur vertical (direction)
VERTICAL_MOTOR_PIN2 = 17    # GPIO pin pour le moteur vertical (direction)
VERTICAL_MOTOR_EN = 18      # GPIO pin pour le moteur vertical (enable/PWM)

HORIZONTAL_MOTOR_PIN1 = 19  # GPIO pin pour le moteur horizontal (direction)
HORIZONTAL_MOTOR_PIN2 = 20  # GPIO pin pour le moteur horizontal (direction)
HORIZONTAL_MOTOR_EN = 21    # GPIO pin pour le moteur horizontal (enable/PWM)

# Initialisation des moteurs
class Motor:
    def __init__(self, pin1, pin2, enable_pin):
        self.pin1 = Pin(pin1, Pin.OUT)
        self.pin2 = Pin(pin2, Pin.OUT)
        self.enable = PWM(Pin(enable_pin))
        self.enable.freq(1000)
        self.current_angle = 0
        self.stop()
    
    def move(self, direction, speed):
        if direction > 0:
            self.pin1.value(1)
            self.pin2.value(0)
        else:
            self.pin1.value(0)
            self.pin2.value(1)
        
        # Conversion de la vitesse (0-100) en valeur PWM (0-65535)
        pwm_value = int(abs(speed) * 655.35)
        self.enable.duty_u16(pwm_value)
    
    def stop(self):
        self.pin1.value(0)
        self.pin2.value(0)
        self.enable.duty_u16(0)

# Création des objets moteur
vertical_motor = Motor(VERTICAL_MOTOR_PIN1, VERTICAL_MOTOR_PIN2, VERTICAL_MOTOR_EN)
horizontal_motor = Motor(HORIZONTAL_MOTOR_PIN1, HORIZONTAL_MOTOR_PIN2, HORIZONTAL_MOTOR_EN)

# Initialisation du Bluetooth
ble = bluetooth.BLE()
sp = BLESimplePeripheral(ble)

def move_to_angle(motor, target_angle, current_angle):
    """Déplace le moteur vers l'angle cible"""
    angle_diff = target_angle - current_angle
    
    if abs(angle_diff) < 1:
        motor.stop()
        return target_angle
    
    # Définir la direction et la vitesse en fonction de la différence d'angle
    direction = 1 if angle_diff > 0 else -1
    speed = min(100, abs(angle_diff) * 2)  # Vitesse proportionnelle à la distance
    
    motor.move(direction, speed)
    time.sleep(0.1)  # Petit délai pour le mouvement
    
    return current_angle + (direction * 1)  # Incrément de 1 degré

# Variables pour stocker les angles actuels
current_vertical = 45
current_horizontal = 0

def on_rx(data):
    global current_vertical, current_horizontal
    
    try:
        # Décodage de la commande reçue
        command = data.decode().strip()
        cmd_type, value = command.split(':')
        target_angle = float(value)
        
        # Traitement des commandes
        if cmd_type == "VERTICAL":
            if 0 <= target_angle <= 90:
                while abs(current_vertical - target_angle) > 1:
                    current_vertical = move_to_angle(vertical_motor, target_angle, current_vertical)
                vertical_motor.stop()
                
        elif cmd_type == "HORIZONTAL":
            if -45 <= target_angle <= 45:
                while abs(current_horizontal - target_angle) > 1:
                    current_horizontal = move_to_angle(horizontal_motor, target_angle, current_horizontal)
                horizontal_motor.stop()
                
    except Exception as e:
        print("Erreur:", e)
    finally:
        vertical_motor.stop()
        horizontal_motor.stop()

# Configuration du callback Bluetooth
sp.on_write(on_rx)

# Boucle principale
while True:
    if sp.is_connected():
        # Gestion des connexions Bluetooth
        sp.advertise()
    time.sleep(0.1) 