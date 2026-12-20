class PrayerTimeModel {
  final String name;
  final String time;
  final String period;

  const PrayerTimeModel({
    required this.name,
    required this.time,
    required this.period,
  });

  static const List<PrayerTimeModel> prayers = [
    PrayerTimeModel(name: 'Fajr', time: '04:04', period: 'AM'),
    PrayerTimeModel(name: 'Dhuhr', time: '01:01', period: 'PM'),
    PrayerTimeModel(name: 'ASR', time: '04:38', period: 'PM'),
    PrayerTimeModel(name: 'Maghrib', time: '07:57', period: 'PM'),
    PrayerTimeModel(name: 'Isha', time: '09:24', period: 'PM'),
  ];
}