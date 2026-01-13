 import 'package:url_launcher/url_launcher.dart';

class AppLauncher {
  static Future<void> phone(String phone) async {
    final uri = Uri.parse('tel:$phone');
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  static Future<void> telegram(String phoneOrUsername) async {
    // Если username: tg://resolve?domain=username
    // Если телефон — лучше deep link в чат не всегда работает без username.
    final uri = Uri.parse('https://t.me/$phoneOrUsername');
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  static Future<void> whatsapp(String phone) async {
    final normalized = phone.replaceAll(RegExp(r'[^0-9+]'), '');
    final uri = Uri.parse('https://wa.me/${normalized.replaceAll('+', '')}');
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
