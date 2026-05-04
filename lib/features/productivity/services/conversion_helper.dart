class ConversionHelper {
  // Konversi Waktu Global (berdasarkan UTC)
  static Map<String, String> getGlobalTimes() {
    DateTime nowUtc = DateTime.now().toUtc();
    
    return {
      'WIB (Jakarta)': nowUtc.add(const Duration(hours: 7)).toString().substring(11, 16),
      'WITA (Bali)': nowUtc.add(const Duration(hours: 8)).toString().substring(11, 16),
      'WIT (Papua)': nowUtc.add(const Duration(hours: 9)).toString().substring(11, 16),
      'London': nowUtc.add(const Duration(hours: 1)).toString().substring(11, 16), // Asumsi BST/UTC+1
    };
  }

  // Konversi Mata Uang (Mock up - Idealnya dari API)
  static double convertIDRto(double amountIDR, String targetCurrency) {
    Map<String, double> exchangeRates = {
      'USD': 0.000062, // 1 IDR = 0.000062 USD
      'EUR': 0.000057, // 1 IDR = 0.000057 EUR
    };
    return amountIDR * (exchangeRates[targetCurrency] ?? 0.0);
  }
}