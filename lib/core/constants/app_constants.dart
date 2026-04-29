import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConstants {
  const AppConstants._();

  static const String appName = 'Live Tracking';
  static final String googleMapsApiKey = dotenv.get(
    'GOOGLE_MAPS_API_KEY',
    fallback: '',
  );
}
