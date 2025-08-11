class ApiConfig {
  // Your Mocki.io API URL
  static const String baseUrl = 'https://mocki.io/v1/ee82c1d5-2811-4621-9cdc-c578b9f8e699';

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);

  // Headers
  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
}