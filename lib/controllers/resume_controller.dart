import 'package:download/download.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class ResumeController extends GetxController {
  static const String resumeUrl = '/assets/resume/Nidhi Resume.pdf';

  final isDownloading = false.obs;
  final hasError = false.obs;

  Future<void> viewResume() async {
    await _openUrl();
  }

  Future<void> downloadResume() async {
    if (isDownloading.value) return;
    isDownloading.value = true;
    hasError.value = false;

    try {
      final stream = Stream.fromIterable('download'.codeUnits);
      download(stream, 'Nidhi Resume.pdf');
    } catch (_) {
      hasError.value = true;
      await _retry();
    } finally {
      isDownloading.value = false;
    }
  }

  Future<void> _retry() async {
    try {
      await Future.delayed(Duration(seconds: 1));
      final stream = Stream.fromIterable('download'.codeUnits);
      download(stream, 'Nidhi Resume.pdf');
      hasError.value = false;
    } catch (_) {
      hasError.value = true;
      Get.snackbar(
        'Download Failed',
        'Please try again later',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> _openUrl() async {
    final uri = Uri.parse(resumeUrl);
    final launched = await launchUrl(uri, webOnlyWindowName: '_blank');
    if (!launched) throw Exception('Launch failed');
  }
}
