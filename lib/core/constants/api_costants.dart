class ApiConstant {
  static const domain = 'https://www.talasreklama.com';
  static get login => '/auth/login/';
  static get register => '/auth/register/';
  static get logout => '/auth/logout/';
  static get profile => '/auth/me/';
  static get updateProfile => '/auth/me/update/';
  static get myAds => '/api/my-ads/';
  static String removeAd(int id) => '/api/ads/$id/delete/';
}
