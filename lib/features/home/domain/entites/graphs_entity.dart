import 'package:getx_clean_architecture/features/home/domain/entites/digestion_chart_entity.dart';
import 'package:getx_clean_architecture/features/home/domain/entites/food_intake_pie_entity.dart';
import 'package:getx_clean_architecture/features/home/domain/entites/micronutrient_bar_entity.dart';

class GraphsEntity {
  DigestionChartEntity? digestionChart;
  List<FoodIntakePieEntity>? foodIntakePie;
  List<String>? waterIntake;
  MicronutrientBarEntity? micronutrientBar;

  GraphsEntity({
    this.digestionChart,
    this.foodIntakePie,
    this.waterIntake,
    this.micronutrientBar,
  });
}
