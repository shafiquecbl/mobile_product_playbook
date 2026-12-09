/// Illustrative studio records for a starter fed at 9 PM at 22 °C.
/// A real planner would learn these windows from this baker's feeding log.
enum MorningSlot {
  six(6, 2),
  seven(7, 4),
  eight(8, 6);

  const MorningSlot(this.hour, this.parts);
  final int hour;
  final int parts;
  String get time => '$hour:00 AM';
  String get ratio => '1:$parts:$parts';
  int get starterGrams => 10;
  int get flourGrams => starterGrams * parts;
  int get waterGrams => flourGrams;
  int get totalGrams => starterGrams + flourGrams + waterGrams;
  int get overnightHours => 3 + hour;
}
