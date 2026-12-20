class SuraModel {
  final int index;
  final String nameEn;
  final String nameAr;
  final int versesCount;
  final List<String> verses;

  const SuraModel({
    required this.index,
    required this.nameEn,
    required this.nameAr,
    required this.versesCount,
    required this.verses,
  });
}