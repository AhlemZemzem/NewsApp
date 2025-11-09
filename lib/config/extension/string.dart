extension AppString on String {
  String get baseUrlNews => 'newsapi.org';
  String get baseUrl => '/v2/$this';
  String get baseUrlUrlWithEverything => 'everything'.baseUrl;
  String get baseUrlWithTop => 'top-headlines'.baseUrl;
  String get getApiKey => '1bd123c63277482eaba9f8e6a0663b16';

}