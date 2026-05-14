class AppConfig {
  // Switch to false once your backend is ready and running.
  static const bool useMockBackend = false;

  // Use the emulator loopback address for Android emulators.
  // Update this value for real device testing or production.
  static const String backendBaseUrl = 'http://localhost:8000';
}
