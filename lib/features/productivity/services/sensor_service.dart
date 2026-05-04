import 'dart:async';
import 'package:sensors_plus/sensors_plus.dart';

class SensorService {
  StreamSubscription? _gyroSubscription;
  StreamSubscription? _accelSubscription;

  // Mendeteksi Focus Mode (HP Ditelungkupkan)
  // Sumbu Z Gyroscope akan berubah drastis saat HP dibalik
  void startFocusDetection(Function(bool isFacedDown) onFocusChanged) {
    _gyroSubscription = gyroscopeEventStream().listen((GyroscopeEvent event) {
      if (event.z > 2.5 || event.z < -2.5) {
        onFocusChanged(true); // HP dibalik cepat = aktifkan mode fokus
      }
    });
  }

  // Mendeteksi aktivitas/gerakan (Pedometer sederhana)
  void startActivityDetection(Function() onStepDetected) {
    _accelSubscription = userAccelerometerEventStream().listen((UserAccelerometerEvent event) {
      // Hitung magnitudo getaran/gerakan
      double magnitude = event.x * event.x + event.y * event.y + event.z * event.z;
      if (magnitude > 15.0) { // Threshold yang menandakan HP terguncang/berjalan
        onStepDetected();
      }
    });
  }

  // Wajib dipanggil saat keluar halaman agar tidak bocor memori
  void dispose() {
    _gyroSubscription?.cancel();
    _accelSubscription?.cancel();
  }
}