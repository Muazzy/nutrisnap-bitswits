class DigestionChartEntity {
  List<DailyEntity>? daily;
  List<WeeklyEntity>? weekly;
  WeeklyMoodEntity? weeklyMood;

  DigestionChartEntity({
    this.daily,
    this.weekly,
    this.weeklyMood,
  });
}

class DailyEntity {
  String? date;
  num? value;

  DailyEntity({
    this.date,
    this.value,
  });
}

class WeeklyEntity {
  String? week;
  num? value;

  WeeklyEntity({
    this.week,
    this.value,
  });
}

class WeeklyMoodEntity {
  List<String>? moods;
  List<String>? days;
  List<num>? values;

  WeeklyMoodEntity({
    this.moods,
    this.days,
    this.values,
  });
}
