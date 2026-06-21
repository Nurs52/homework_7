import 'adjustable.dart';
import 'batteryPowered.dart';
import 'device.dart';

class Smartspeaker extends Device with BatteryPowered implements Adjustable {
  int volume;
  Smartspeaker(super.name, this.volume);

  @override
  void turnOn() {
    print('Speaker $name is ON');
  }

  @override
  void turnOff() {
    print('Speaker $name is OFF');
  }

  @override
  void increase() {
    volume += 5;
  }

  @override
  void decrease() {
    volume -= 5;
  }

  @override
  void showInfo() {
    print('Name: $name,\nVolume: $volume');
  }
}
