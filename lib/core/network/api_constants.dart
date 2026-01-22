class ApiConstant {
  static const String baseUrl = 'https://talasreklama.com/';
  // static const String baseUrl = 'https://www.talasreklama.com/';

  static const String deviceBaseUrl = '${baseUrl}phone/devices/';
  static const domain = 'https://www.talasreklama.com';
  static get login => '/auth/login/';
  static get register => '/auth/register/';
  static get logout => '/auth/logout/';
  static get profile => '/auth/me/';
  static get updateProfile => '/auth/me/update/';
  static get myAds => '/api/my-ads/';
  static String removeAd(int id) => '/api/ads/$id/delete/';
}
