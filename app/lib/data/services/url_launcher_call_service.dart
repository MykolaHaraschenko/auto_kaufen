import 'package:app/domain/services/call_service.dart';
import 'package:url_launcher/url_launcher.dart';

final class UrlLauncherCallService implements CallService {
  const UrlLauncherCallService();

  @override
  Future<bool> call(String phoneNumber) async {
    try {
      return await launchUrl(Uri(scheme: 'tel', path: phoneNumber));
    } on Object {
      return false;
    }
  }
}
