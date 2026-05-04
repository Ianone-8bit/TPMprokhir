import '../../habit/models/habit_model.dart';

class AIService {
  // Prediksi Konsistensi Sederhana
  String predictConsistency(List<HabitModel> habits) {
    if (habits.isEmpty) return "Mulai buat habit pertamamu untuk dianalisis AI!";
    
    int completed = habits.where((h) => h.isCompletedToday == 1).length;
    double ratio = completed / habits.length;

    if (ratio >= 0.8) return "Konsistensi tinggi! Kamu berada di jalur yang benar.";
    if (ratio >= 0.5) return "Bagus, tapi masih bisa ditingkatkan lagi.";
    return "AI menyarankan untuk mulai dari 1 habit kecil agar tidak kewalahan.";
  }

  // Rekomendasi Habit Baru (AI Logic)
  String getRecommendation(String category) {
    switch (category.toLowerCase()) {
      case 'health':
        return "Berdasarkan aktivitasmu, AI menyarankan: 'Minum air putih 2L'.";
      case 'productivity':
        return "AI menyarankan: 'Teknik Pomodoro 25 menit'.";
      default:
        return "AI menyarankan: 'Meditasi 5 menit di pagi hari'.";
    }
  }
}