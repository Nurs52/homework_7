import 'package:homework_7/homework_7.dart' as homework_7;
import 'device.dart';
import 'adjustable.dart';
import 'smartLamp.dart';
import 'smartSpeaker.dart';
import 'smartThermostat.dart';
import 'batteryPowered.dart';

void main() {
  List<Device> devices = [];
  devices.add(Smartlamp('SmartLamp Apple', 75));
  devices.add(Smartspeaker('SmartSpeaker JBL', 90));
  devices.add(SmartThermostat('Beko', 22.0));

  for (var element in devices) {
    element.showInfo();
    element.turnOn();
    if (element is Adjustable) {
      (element as Adjustable).increase();
    }
    if (element is BatteryPowered) {
      (element as BatteryPowered).showBattery();
    }
  }       
  print('All devices processed');
       
}
