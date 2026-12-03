import 'package:url_launcher/url_launcher.dart';

/// Opens the native dialer / maps via intents — no CALL_PHONE permission needed.
abstract final class LauncherService {
  static Future<bool> call(String phone) =>
      launchUrl(Uri(scheme: 'tel', path: phone.replaceAll(' ', '')));

  static Future<bool> navigateTo({required double lat, required double lng, String? label}) {
    final uri = Uri.https('www.google.com', '/maps/dir/', {
      'api': '1',
      'destination': '$lat,$lng',
    });
    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
