import 'device.dart';

class SmartThermostat extends Device {
  double temperature = 22.0;
  SmartThermostat(super.name, this.temperature);

  @override
  void turnOn() {
    print('Thermostat $name is ON');
  }

  @override
  void turnOff() {
    print('Thermostat $name is OFF');
  }

  @override
  void showInfo() {
    super.showInfo();
    print('Name: $name, Temperature: $temperature');
  }
}
