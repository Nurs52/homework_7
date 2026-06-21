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

  Smartlamp lamp = Smartlamp('Test Lamp', 75);
 print('Before: ${lamp.brightness}');
 lamp.increase();
 print('After increase: ${lamp.brightness}');
 lamp.decrease();
 print('After decrease: ${lamp.brightness}'); 
 lamp.increase();
 lamp.increase();
 lamp.increase();
  for(int i = 0;i <= 150;i++){
  lamp.increase();
  
 }
 
 print("In the end ${lamp.brightness}");

}
