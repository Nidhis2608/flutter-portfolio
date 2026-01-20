import 'package:url_launcher/url_launcher.dart';
import 'package:download/download.dart';

class ResumeUtils {
  static const String resumeUrl = '/assets/resume/Nidhi Resume.pdf';

  static Future<void> viewResume() async {
    final uri = Uri.parse(resumeUrl);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not open resume';
    }
  }

  static Future<void> downloadResume() async {
    final stream = Stream.fromIterable('download'.codeUnits);
    download(stream, 'Nidhi Resume.pdf');
  }
}
