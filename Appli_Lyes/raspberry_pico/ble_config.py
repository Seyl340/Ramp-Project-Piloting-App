from micropython import const

# Les mêmes UUIDs que dans l'application Flutter
SERVICE_UUID = const("4fafc201-1fb5-459e-8fcc-c5c9c331914b")
CHAR_UUID = const("beb5483e-36e1-4688-b7f5-ea07361b26a8")

# Configuration BLE
DEVICE_NAME = const("RampeBoccia")
MANUFACTURER_ID = const(0x02A29)

# Caractéristiques du service
SERVICE_CHARACTERISTICS = (
    (CHAR_UUID, 
     bluetooth.FLAG_READ | bluetooth.FLAG_WRITE | bluetooth.FLAG_NOTIFY,),
)