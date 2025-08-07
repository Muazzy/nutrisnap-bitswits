import 'dart:convert';
import 'package:getx_clean_architecture/features/home/domain/entites/home_response_entity.dart';
import 'package:getx_clean_architecture/features/home/domain/entites/daily_targets_entity.dart';
import 'package:getx_clean_architecture/features/home/domain/entites/graphs_entity.dart';
import 'package:getx_clean_architecture/features/home/domain/entites/recommendations_entity.dart';
import 'package:getx_clean_architecture/features/home/domain/entites/categories_entity.dart';
import 'package:getx_clean_architecture/features/home/domain/entites/digestion_chart_entity.dart';
import 'package:getx_clean_architecture/features/home/domain/entites/food_intake_pie_entity.dart';
import 'package:getx_clean_architecture/features/home/domain/entites/micronutrient_bar_entity.dart';

class HomeResponseModel extends HomeResponseEntity {
  HomeResponseModel({
    required super.dailyTargets,
    required super.graphs,
    required super.recommendations,
    required super.categories,
  });

  HomeResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['daily_targets'] != null) {
      dailyTargets = <DailyTargetsModel>[];
      json['daily_targets'].forEach((v) {
        dailyTargets!.add(DailyTargetsModel.fromJson(v));
      });
    }
    graphs =
        json['graphs'] != null ? GraphsModel.fromJson(json['graphs']) : null;
    if (json['recommendations'] != null) {
      recommendations = <RecommendationsModel>[];
      json['recommendations'].forEach((v) {
        recommendations!.add(RecommendationsModel.fromJson(v));
      });
    }
    if (json['categories'] != null) {
      categories = <CategoriesModel>[];
      json['categories'].forEach((v) {
        categories!.add(CategoriesModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (dailyTargets != null) {
      data['daily_targets'] =
          dailyTargets!.map((v) => (v as DailyTargetsModel).toJson()).toList();
    }
    if (graphs != null) {
      data['graphs'] = (graphs as GraphsModel).toJson();
    }
    if (recommendations != null) {
      data['recommendations'] = recommendations!
          .map((v) => (v as RecommendationsModel).toJson())
          .toList();
    }
    if (categories != null) {
      data['categories'] =
          categories!.map((v) => (v as CategoriesModel).toJson()).toList();
    }
    return data;
  }

  String encode() {
    return jsonEncode(toJson());
  }

  static HomeResponseModel? decode(String jsonString) {
    try {
      final Map<String, dynamic> json = jsonDecode(jsonString);
      return HomeResponseModel.fromJson(json);
    } catch (e) {
      return null;
    }
  }
}

class DailyTargetsModel extends DailyTargetsEntity {
  DailyTargetsModel({
    required super.name,
    required super.totalTarget,
    required super.achievedTarget,
  });

  DailyTargetsModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    totalTarget = json['total_target'];
    achievedTarget = json['achieved_target'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['total_target'] = totalTarget;
    data['achieved_target'] = achievedTarget;
    return data;
  }
}

class GraphsModel extends GraphsEntity {
  GraphsModel({
    required super.digestionChart,
    required super.foodIntakePie,
    required super.waterIntake,
    required super.micronutrientBar,
  });

  GraphsModel.fromJson(Map<String, dynamic> json) {
    digestionChart = json['digestion_chart'] != null
        ? DigestionChartModel.fromJson(json['digestion_chart'])
        : null;
    if (json['food_intake_pie'] != null) {
      foodIntakePie = <FoodIntakePieModel>[];
      json['food_intake_pie'].forEach((v) {
        foodIntakePie!.add(FoodIntakePieModel.fromJson(v));
      });
    }
    waterIntake = json['water_intake']?.cast<String>();
    micronutrientBar = json['micronutrient_bar'] != null
        ? MicronutrientBarModel.fromJson(json['micronutrient_bar'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (digestionChart != null) {
      data['digestion_chart'] =
          (digestionChart as DigestionChartModel).toJson();
    }
    if (foodIntakePie != null) {
      data['food_intake_pie'] = foodIntakePie!
          .map((v) => (v as FoodIntakePieModel).toJson())
          .toList();
    }
    data['water_intake'] = waterIntake;
    if (micronutrientBar != null) {
      data['micronutrient_bar'] =
          (micronutrientBar as MicronutrientBarModel).toJson();
    }
    return data;
  }
}

class DigestionChartModel extends DigestionChartEntity {
  DigestionChartModel({
    required super.daily,
    required super.weekly,
    required super.weeklyMood,
  });

  DigestionChartModel.fromJson(Map<String, dynamic> json) {
    if (json['daily'] != null) {
      daily = <DailyModel>[];
      json['daily'].forEach((v) {
        daily!.add(DailyModel.fromJson(v));
      });
    }
    if (json['weekly'] != null) {
      weekly = <WeeklyModel>[];
      json['weekly'].forEach((v) {
        weekly!.add(WeeklyModel.fromJson(v));
      });
    }
    weeklyMood = json['weekly_mood'] != null
        ? WeeklyMoodModel.fromJson(json['weekly_mood'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (daily != null) {
      data['daily'] = daily!.map((v) => (v as DailyModel).toJson()).toList();
    }
    if (weekly != null) {
      data['weekly'] = weekly!.map((v) => (v as WeeklyModel).toJson()).toList();
    }
    if (weeklyMood != null) {
      data['weekly_mood'] = (weeklyMood as WeeklyMoodModel).toJson();
    }
    return data;
  }
}

class DailyModel extends DailyEntity {
  DailyModel({
    required super.date,
    required super.value,
  });

  DailyModel.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['date'] = date;
    data['value'] = value;
    return data;
  }
}

class WeeklyModel extends WeeklyEntity {
  WeeklyModel({
    required super.week,
    required super.value,
  });

  WeeklyModel.fromJson(Map<String, dynamic> json) {
    week = json['week'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['week'] = week;
    data['value'] = value;
    return data;
  }
}

class WeeklyMoodModel extends WeeklyMoodEntity {
  WeeklyMoodModel({
    required super.moods,
    required super.days,
    required super.values,
  });

  WeeklyMoodModel.fromJson(Map<String, dynamic> json) {
    moods = json['moods']?.cast<String>();
    days = json['days']?.cast<String>();
    values = json['values']?.cast<int>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['moods'] = moods;
    data['days'] = days;
    data['values'] = values;
    return data;
  }
}

class FoodIntakePieModel extends FoodIntakePieEntity {
  FoodIntakePieModel({
    required super.meal,
    required super.percentage,
    required super.calories,
  });

  FoodIntakePieModel.fromJson(Map<String, dynamic> json) {
    meal = json['meal'];
    percentage = json['percentage'];
    calories = json['calories'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['meal'] = meal;
    data['percentage'] = percentage;
    data['calories'] = calories;
    return data;
  }
}

class MicronutrientBarModel extends MicronutrientBarEntity {
  MicronutrientBarModel({
    required super.days,
    required super.values,
  });

  MicronutrientBarModel.fromJson(Map<String, dynamic> json) {
    days = json['days']?.cast<int>();
    values = json['values']?.cast<int>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['days'] = days;
    data['values'] = values;
    return data;
  }
}

class RecommendationsModel extends RecommendationsEntity {
  RecommendationsModel({
    required super.heading,
    required super.image,
    required super.durationInDays,
    required super.dietPlan,
  });

  RecommendationsModel.fromJson(Map<String, dynamic> json) {
    heading = json['heading'];
    image = json['image'];
    durationInDays = json['duration_in_days'];
    dietPlan = json['diet_plan'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['heading'] = heading;
    data['image'] = image;
    data['duration_in_days'] = durationInDays;
    data['diet_plan'] = dietPlan;
    return data;
  }
}

class CategoriesModel extends CategoriesEntity {
  CategoriesModel({
    required super.name,
    required super.image,
    required super.description,
  });

  CategoriesModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    image = json['image'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['image'] = image;
    data['description'] = description;
    return data;
  }
}
