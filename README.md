# Smart Building IoT Lab

Install tools:
sudo apt update
sudo apt install mosquitto mosquitto-clients git -y

Clone the lab:
git clone https://github.com/itclassdemos/iot-demo-lab.git
cd iot-demo-lab

Run the sensor simulator:
chmod +x sensors.sh
./sensors.sh

Watch MQTT traffic (optional):
mosquitto_sub -t "building/#" -v
# iot-demo-lab
