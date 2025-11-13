import 'package:injectable/injectable.dart';

@LazySingleton()
class AppConfig {
  late String baseUrl;
  late String flavorName;

  String getBaseUrl() => baseUrl;

  String getFlavorName() => flavorName;

  void initialize({
    required String baseUrl,
    required String flavorName,
  }) {
    this.baseUrl = baseUrl;
    this.flavorName = flavorName;
  }
}
