class ApiConfig {
  // For development with Android Emulator
  static const String baseUrl = 'http://10.0.2.2:8000';
  
  // For web development (when running with 'flutter run -d chrome)
  static const String webBaseUrl = 'http://localhost:8000';
  
  // For production (replace with your actual production URL)
  static const String prodBaseUrl = 'https://your-production-api.com';
  
  // Get the appropriate base URL based on the platform
  static String getBaseUrl({bool isWeb = false}) {
    if (isWeb) {
      return webBaseUrl;
    }
    return baseUrl;
  }
}
