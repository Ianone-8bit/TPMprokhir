import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';

class ExternalService {
  // API Motivasi (Contoh menggunakan ZenQuotes atau sejenisnya)
  Future<String> fetchDailyQuote() async {
    try {
      final response = await http.get(Uri.parse('https://zenquotes.io/api/random'));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return "${data[0]['q']} - ${data[0]['a']}";
      }
      return "Tersenyumlah, hari ini adalah kesempatan baru.";
    } catch (e) {
      return "Tetap semangat meski offline!";
    }
  }

  // LBS: Mencari Lokasi Pengguna (Kriteria 4)
  Future<Position?> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return null;

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return null;
    }

    return await Geolocator.getCurrentPosition();
  }
}