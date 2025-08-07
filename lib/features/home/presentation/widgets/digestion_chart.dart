import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:getx_clean_architecture/core/theme/app_color.dart';
import 'package:getx_clean_architecture/core/theme/text_styling.dart';
import 'package:getx_clean_architecture/features/home/domain/entites/digestion_chart_entity.dart';

/// Digestion Chart Widget with mood indicators and weekly data visualization
/// Displays a line chart with emoji mood indicators on the left side
class DigestionChart extends StatelessWidget {
  final DigestionChartEntity? digestionData;
  final bool isLoading;
  final String selectedPeriod; // New parameter to control data display

  const DigestionChart({
    super.key,
    this.digestionData,
    this.isLoading = false,
    this.selectedPeriod = 'Weekly', // Default to weekly view
  });

  @override
  Widget build(BuildContext context) {
    // If loading, show shimmer placeholder
    if (isLoading) {
      return _buildShimmerChart();
    }

    // If no data, show empty state
    if (digestionData == null) {
      return _buildEmptyChart();
    }

    // Check if we have data for the selected period
    final hasDataForPeriod = _hasDataForSelectedPeriod();
    if (!hasDataForPeriod) {
      return _buildNoDataForPeriodChart();
    }

    return AspectRatio(
      aspectRatio: 1.15,
      child: Row(
        children: [
          // Left side mood indicators (emojis) - only show for weekly mood data
          if (selectedPeriod == 'Weekly' && digestionData?.weeklyMood != null)
            _buildMoodIndicators(),

          if (selectedPeriod == 'Weekly' && digestionData?.weeklyMood != null)
            8.w.horizontalSpace,

          // Main chart area
          Expanded(
            child: LineChart(
              LineChartData(
                lineTouchData: _lineTouchData,
                gridData: _gridData,
                titlesData: _titlesData,
                borderData: _borderData,
                lineBarsData: _lineBarsData,
                minX: 0,
                maxX: _getMaxX(),
                minY: 0,
                maxY: _getMaxY(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Checks if there's data available for the selected period
  bool _hasDataForSelectedPeriod() {
    switch (selectedPeriod) {
      case 'Daily':
        return digestionData?.daily?.isNotEmpty ?? false;
      case 'Weekly':
        // Check for weekly mood data first, then weekly digestion data
        if (digestionData?.weeklyMood?.values?.isNotEmpty ?? false) {
          return true;
        }
        return digestionData?.weekly?.isNotEmpty ?? false;
      case 'Monthly':
        // Monthly data not implemented yet
        return false;
      default:
        return false;
    }
  }

  /// Gets the maximum X value based on the selected period and available data
  double _getMaxX() {
    switch (selectedPeriod) {
      case 'Daily':
        final dailyData = digestionData?.daily ?? [];
        return dailyData.isNotEmpty ? (dailyData.length - 1).toDouble() : 0;
      case 'Weekly':
        // For weekly mood, we show 7 days (0-6)
        if (digestionData?.weeklyMood != null) {
          final values = digestionData?.weeklyMood?.values ?? [];
          return values.isNotEmpty ? (values.length - 1).toDouble() : 0;
        }
        // For weekly digestion data, show number of weeks
        final weeklyData = digestionData?.weekly ?? [];
        return weeklyData.isNotEmpty ? (weeklyData.length - 1).toDouble() : 0;
      case 'Monthly':
        // Placeholder for monthly data
        return 0;
      default:
        return 0;
    }
  }

  /// Gets the maximum Y value based on the data type
  double _getMaxY() {
    switch (selectedPeriod) {
      case 'Daily':
        final dailyData = digestionData?.daily ?? [];
        if (dailyData.isNotEmpty) {
          final maxValue = dailyData
              .map((d) => d.value?.toDouble() ?? 0)
              .reduce((a, b) => a > b ? a : b);
          return (maxValue * 1.2)
              .clamp(5, double.infinity); // Add 20% padding, minimum 5
        }
        return 10;
      case 'Weekly':
        if (digestionData?.weeklyMood != null) {
          final values = digestionData?.weeklyMood?.values ?? [];
          if (values.isNotEmpty) {
            final maxValue =
                values.map((v) => v.toDouble()).reduce((a, b) => a > b ? a : b);
            return (maxValue * 1.2).clamp(5, double.infinity);
          }
          return 5; // Mood values are 1-5
        }
        final weeklyData = digestionData?.weekly ?? [];
        if (weeklyData.isNotEmpty) {
          final maxValue = weeklyData
              .map((w) => w.value?.toDouble() ?? 0)
              .reduce((a, b) => a > b ? a : b);
          return (maxValue * 1.2).clamp(5, double.infinity);
        }
        return 25;
      case 'Monthly':
        return 100; // Placeholder
      default:
        return 5;
    }
  }

  /// Builds the mood indicators (emojis) on the left side
  Widget _buildMoodIndicators() {
    final moods = digestionData?.weeklyMood?.moods ?? [];

    // Default mood emojis if API doesn't provide them
    final defaultMoods = ['😠', '😢', '😴', '😐', '😊'];
    final moodEmojis = moods.isNotEmpty ? _getMoodEmojis(moods) : defaultMoods;

    return SizedBox(
      width: 40.w,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: moodEmojis.reversed
            .map(
              (emoji) => Container(
                width: 32.w,
                height: 32.w,
                decoration: const BoxDecoration(
                  color: AppColors.lightGreyf7f7f7,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    emoji,
                    style: TextStyle(fontSize: 18.sp),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  /// Maps mood strings to appropriate emoji representations
  List<String> _getMoodEmojis(List<String> moods) {
    return moods.map((mood) {
      switch (mood.toLowerCase()) {
        case 'angry':
          return '😠';
        case 'sad':
          return '😢';
        case 'sleepy':
          return '😴';
        case 'okay':
          return '😐';
        case 'happy':
          return '😊';
        default:
          return '😐';
      }
    }).toList();
  }

  /// Touch data configuration for interactive tooltips
  LineTouchData get _lineTouchData => LineTouchData(
        handleBuiltInTouches: true,
        touchTooltipData: LineTouchTooltipData(
          getTooltipColor: (touchedSpot) => AppColors.blue47C1EE,
          getTooltipItems: (List<LineBarSpot> touchedBarSpots) {
            return touchedBarSpots.map((barSpot) {
              return _buildTooltipItem(barSpot);
            }).toList();
          },
        ),
      );

  /// Builds tooltip content based on the selected period and data type
  LineTooltipItem _buildTooltipItem(LineBarSpot barSpot) {
    final index = barSpot.x.toInt();
    final value = barSpot.y;

    switch (selectedPeriod) {
      case 'Daily':
        final dailyData = digestionData?.daily ?? [];
        final dateText = index < dailyData.length
            ? _formatDate(dailyData[index].date ?? '')
            : 'Day ${index + 1}';
        return LineTooltipItem(
          '$dateText\n',
          myTextStyle.font_12w400.copyWith(color: AppColors.white),
          children: [
            TextSpan(
              text: 'Score: ${value.toInt()}',
              style: myTextStyle.font_14w700.copyWith(color: AppColors.white),
            ),
          ],
        );

      case 'Weekly':
        // If weekly mood data is available, show mood information
        if (digestionData?.weeklyMood != null) {
          final days = digestionData?.weeklyMood?.days ??
              ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
          final dayName = index < days.length ? days[index] : 'Day';
          final moodValue = value.toInt();
          final moods = digestionData?.weeklyMood?.moods ??
              ['angry', 'sad', 'sleepy', 'okay', 'happy'];
          final moodName = moodValue > 0 && moodValue <= moods.length
              ? moods[moodValue - 1]
              : 'okay';

          return LineTooltipItem(
            '$dayName\n',
            myTextStyle.font_12w400.copyWith(color: AppColors.white),
            children: [
              TextSpan(
                text: moodName.capitalizeFirst,
                style: myTextStyle.font_14w700.copyWith(color: AppColors.white),
              ),
            ],
          );
        } else {
          // Weekly digestion data
          final weeklyData = digestionData?.weekly ?? [];
          final weekText = index < weeklyData.length
              ? weeklyData[index].week ?? 'Week ${index + 1}'
              : 'Week ${index + 1}';
          return LineTooltipItem(
            '$weekText\n',
            myTextStyle.font_12w400.copyWith(color: AppColors.white),
            children: [
              TextSpan(
                text: 'Score: ${value.toInt()}',
                style: myTextStyle.font_14w700.copyWith(color: AppColors.white),
              ),
            ],
          );
        }

      case 'Monthly':
        final months = [
          'Jan',
          'Feb',
          'Mar',
          'Apr',
          'May',
          'Jun',
          'Jul',
          'Aug',
          'Sep',
          'Oct',
          'Nov',
          'Dec'
        ];
        final monthName = index < months.length ? months[index] : 'Month';
        return LineTooltipItem(
          '$monthName\n',
          myTextStyle.font_12w400.copyWith(color: AppColors.white),
          children: [
            TextSpan(
              text: 'Score: ${value.toInt()}',
              style: myTextStyle.font_14w700.copyWith(color: AppColors.white),
            ),
          ],
        );

      default:
        return LineTooltipItem(
          'Data Point\n',
          myTextStyle.font_12w400.copyWith(color: AppColors.white),
          children: [
            TextSpan(
              text: 'Value: ${value.toInt()}',
              style: myTextStyle.font_14w700.copyWith(color: AppColors.white),
            ),
          ],
        );
    }
  }

  /// Formats date string for display
  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      final months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec'
      ];
      return '${months[date.month - 1]} ${date.day}';
    } catch (e) {
      return dateString;
    }
  }

  /// Grid configuration - transparent vertical lines, no horizontal lines
  FlGridData get _gridData => FlGridData(
        show: true,
        drawVerticalLine: true,
        drawHorizontalLine: false,
        getDrawingVerticalLine: (value) {
          return const FlLine(
            color: Colors.transparent,
            strokeWidth: 0,
          );
        },
      );

  /// Border configuration - no borders for clean look
  FlBorderData get _borderData => FlBorderData(show: false);

  /// Titles configuration for days of the week
  FlTitlesData get _titlesData => FlTitlesData(
        bottomTitles: AxisTitles(
          sideTitles: _bottomTitles,
        ),
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        leftTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
      );

  /// Bottom titles showing days of the week
  SideTitles get _bottomTitles => SideTitles(
        showTitles: true,
        reservedSize: 32.h,
        interval: 1,
        getTitlesWidget: _bottomTitleWidgets,
      );

  /// Widget builder for bottom day labels
  Widget _bottomTitleWidgets(double value, TitleMeta meta) {
    final index = value.toInt();

    switch (selectedPeriod) {
      case 'Daily':
        final dailyData = digestionData?.daily ?? [];
        if (index < 0 || index >= dailyData.length) {
          return const SizedBox.shrink();
        }

        final dateText = _formatDate(dailyData[index].date ?? '');
        return Text(
          dateText,
          style: myTextStyle.font_10w400.copyWith(color: AppColors.grey),
          textAlign: TextAlign.center,
        );

      case 'Weekly':
        // For weekly mood, show days of the week
        if (digestionData?.weeklyMood != null) {
          final days = digestionData?.weeklyMood?.days ??
              ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
          if (index < 0 || index >= days.length) {
            return const SizedBox.shrink();
          }
          return Text(
            days[index],
            style: myTextStyle.font_10w400.copyWith(color: AppColors.grey),
            textAlign: TextAlign.center,
          );
        } else {
          // For weekly digestion data, show week numbers
          final weeklyData = digestionData?.weekly ?? [];
          if (index < 0 || index >= weeklyData.length) {
            return const SizedBox.shrink();
          }
          final weekText = weeklyData[index].week ?? 'W${index + 1}';
          return Text(
            weekText.replaceAll('Week ', 'W'),
            style: myTextStyle.font_10w400.copyWith(color: AppColors.grey),
            textAlign: TextAlign.center,
          );
        }

      case 'Monthly':
        final months = [
          'Jan',
          'Feb',
          'Mar',
          'Apr',
          'May',
          'Jun',
          'Jul',
          'Aug',
          'Sep',
          'Oct',
          'Nov',
          'Dec'
        ];
        if (index < 0 || index >= months.length) {
          return const SizedBox.shrink();
        }
        return Text(
          months[index],
          style: myTextStyle.font_10w400.copyWith(color: AppColors.grey),
          textAlign: TextAlign.center,
        );

      default:
        return const SizedBox.shrink();
    }
  }

  /// Line chart data configuration with gradient fill
  List<LineChartBarData> get _lineBarsData => [
        LineChartBarData(
          isCurved: true,
          color: AppColors.blue47C1EE,
          barWidth: 3.w,
          isStrokeCapRound: true,
          dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              colors: [
                AppColors.blue47C1EE.withOpacity(0.3),
                AppColors.blue47C1EE.withOpacity(0.0),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          spots: _getChartSpots(),
        ),
      ];

  /// Converts API data to chart spots based on selected period
  List<FlSpot> _getChartSpots() {
    switch (selectedPeriod) {
      case 'Daily':
        final dailyData = digestionData?.daily ?? [];
        if (dailyData.isEmpty) {
          // Return empty list if no daily data available
          return [];
        }
        return dailyData.asMap().entries.map((entry) {
          final index = entry.key.toDouble();
          final value = entry.value.value?.toDouble() ?? 0;
          return FlSpot(index, value);
        }).toList();

      case 'Weekly':
        // Prioritize weekly mood data if available
        if (digestionData?.weeklyMood != null) {
          final values = digestionData?.weeklyMood?.values ?? [];
          if (values.isNotEmpty) {
            return values.asMap().entries.map((entry) {
              final index = entry.key.toDouble();
              final value = entry.value.toDouble();
              return FlSpot(index, value);
            }).toList();
          }
        }

        // Fall back to weekly digestion data
        final weeklyData = digestionData?.weekly ?? [];
        if (weeklyData.isEmpty) {
          // Return empty list if no weekly data available
          return [];
        }
        return weeklyData.asMap().entries.map((entry) {
          final index = entry.key.toDouble();
          final value = entry.value.value?.toDouble() ?? 0;
          return FlSpot(index, value);
        }).toList();

      case 'Monthly':
        // Monthly data would come from a separate API endpoint
        // For now, return empty list until monthly API is implemented
        return [];

      default:
        // Return empty list for unknown periods
        return [];
    }
  }

  /// Shimmer loading state
  Widget _buildShimmerChart() {
    return Container(
      height: 200.h,
      decoration: BoxDecoration(
        color: AppColors.grayF5F5F5,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Center(
        child: CircularProgressIndicator(
          color: AppColors.primaryColor,
          strokeWidth: 2.w,
        ),
      ),
    );
  }

  /// Empty state when no data is available
  Widget _buildEmptyChart() {
    return Container(
      height: 200.h,
      decoration: BoxDecoration(
        color: AppColors.grayF5F5F5,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.mood_outlined,
              size: 48.w,
              color: AppColors.gray717171,
            ),
            8.h.verticalSpace,
            Text(
              'No digestion data available',
              style: myTextStyle.font_14w500.copyWith(
                color: AppColors.gray717171,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Empty state when no data is available for the selected period
  Widget _buildNoDataForPeriodChart() {
    return Container(
      height: 200.h,
      decoration: BoxDecoration(
        color: AppColors.grayF5F5F5,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.info_outline,
              size: 48.w,
              color: AppColors.gray717171,
            ),
            8.h.verticalSpace,
            Text(
              'No data available for this period.',
              style: myTextStyle.font_14w500.copyWith(
                color: AppColors.gray717171,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
