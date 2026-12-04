import '../../../../core/utils/bengali_digits.dart';
import '../../../soil/domain/entities/soil_reading.dart';
import '../../../weather/domain/entities/weather_forecast.dart';
import '../../domain/entities/crop_recommendation.dart';
import '../../domain/services/explanation_service.dart';

/// Stands in for the Supabase Edge Function + Gemini call. It only restates
/// figures and reasons produced by the rule engine.
class MockExplanationService implements ExplanationService {
  const MockExplanationService();

  @override
  Future<String> explain({
    required String fieldName,
    required SoilReading reading,
    required WeatherForecast forecast,
    required List<CropRecommendation> recommendations,
    required String languageCode,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 1300));
    final bangla = languageCode == 'bn';

    if (recommendations.isEmpty) {
      return bangla
          ? '$fieldName মাঠের জন্য এই মৌসুমে কোনো ফসলের উপযোগিতা পাওয়া যায়নি। মাটি পরীক্ষা করুন বা কী-হলে অংশে বৃষ্টি, তাপমাত্রা ও লবণাক্ততা বদলে দেখুন। এটি ফলনের নিশ্চয়তা নয়।'
          : 'No crop currently fits the planting window for $fieldName. Take a soil reading or use the what-if explorer to test rainfall, temperature and salinity. This is not a yield guarantee.';
    }

    final ph = reading.ph.toStringAsFixed(1);
    final ec = reading.ecDsPerM.toStringAsFixed(1);
    final moisture = reading.moisturePct.toStringAsFixed(0);
    final totalRain = forecast.days
        .fold<double>(0, (sum, day) => sum + day.rainfallMm)
        .toStringAsFixed(0);
    final averageMax = forecast.days.isEmpty
        ? forecast.temperatureC
        : forecast.days.map((day) => day.maxC).reduce((a, b) => a + b) /
              forecast.days.length;
    final temperature = averageMax.toStringAsFixed(0);

    final top = recommendations.first;
    final second = recommendations.length > 1 ? recommendations[1] : null;
    final strength = top.strongestStrength?.message.forLanguage(languageCode);
    final caution = top.strongestConcern?.message.forLanguage(languageCode);

    final buffer = StringBuffer();
    if (bangla) {
      buffer.writeln(
        '$fieldName মাঠের সর্বশেষ মাটির পরিমাপে pH $ph, লবণাক্ততা $ec dS/m এবং আর্দ্রতা $moisture% পাওয়া গেছে। আগামী ৭ দিনে প্রায় $totalRain মিমি বৃষ্টি এবং গড় সর্বোচ্চ তাপমাত্রা $temperature°সে থাকতে পারে।\n',
      );
      buffer.writeln(
        '${top.crop.name.bn} সবচেয়ে ভালো মিল (${top.score}/১০০)। '
        '${strength ?? ''}\n',
      );
      if (caution != null) {
        buffer.writeln('মূল সতর্কতা: $caution\n');
      }
      if (second != null) {
        buffer.writeln(
          'এরপর রয়েছে ${second.crop.name.bn} (${second.score}/১০০), '
          'বপন সময় ${second.crop.plantingWindow.bn}।\n',
        );
      }
      buffer.write(
        'এই ব্যাখ্যা কেবল নিয়মভিত্তিক ইঞ্জিনের তথ্য ও কারণ পুনরায় বলে। '
        'এটি অবস্থান পরিবর্তন করে না, এবং ফলন বা লাভের নিশ্চয়তা নয়।',
      );
      return BengaliDigits.convert(buffer.toString());
    }

    buffer.writeln(
      'For $fieldName, the latest soil reading shows pH $ph, salinity $ec dS/m and $moisture% moisture. The 7-day forecast brings about $totalRain mm of rain with an average high of $temperature°C.\n',
    );
    buffer.writeln(
      '${top.crop.name.en} is the best match (${top.score}/100). '
      '${strength ?? ''}\n',
    );
    if (caution != null) {
      buffer.writeln('Main caution: $caution\n');
    }
    if (second != null) {
      buffer.writeln(
        '${second.crop.name.en} follows at ${second.score}/100, '
        'with a planting window of ${second.crop.plantingWindow.en}.\n',
      );
    }
    buffer.write(
      'This explanation only restates the rule engine\'s data and reasons. '
      'It does not change the ranking, and it is not a yield or profit guarantee.',
    );
    return buffer.toString();
  }
}
