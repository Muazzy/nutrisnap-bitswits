import 'package:getx_clean_architecture/features/home/domain/entites/daily_targets_entity.dart';
import 'package:getx_clean_architecture/features/home/domain/entites/graphs_entity.dart';
import 'package:getx_clean_architecture/features/home/domain/entites/recommendations_entity.dart';
import 'package:getx_clean_architecture/features/home/domain/entites/categories_entity.dart';

class HomeResponseEntity {
  List<DailyTargetsEntity>? dailyTargets;
  GraphsEntity? graphs;
  List<RecommendationsEntity>? recommendations;
  List<CategoriesEntity>? categories;

  HomeResponseEntity({
    this.dailyTargets,
    this.graphs,
    this.recommendations,
    this.categories,
  });
}
