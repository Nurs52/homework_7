import 'dart:math';

import 'adjustable.dart';
import 'device.dart';
import 'batteryPowered.dart';

class Smartlamp extends Device with BatteryPowered implements Adjustable {
  int brightness;
  Smartlamp(super.name, this.brightness);

  @override
  void turnOn() {
    print('Lamp $name is ON');
  }

  @override
  void turnOff() {
    print('Lamp $name is OFF');
  }

  @override
  increase() {
    brightness += 10;
    brightness = min(brightness, 100);
  }

  @override
  decrease() {
    brightness -= 10;
    brightness = max(brightness, 0);
  }

  @override
  void showInfo() {
    super.showInfo();
    print('Name: $name, Brighntess: $brightness');
  }
}
