import 'package:url_launcher/url_launcher.dart';

void downloadFile(String url, String filename) async {
  final Uri uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri);
  }
}
