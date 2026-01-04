import 'package:url_launcher/url_launcher.dart';

Future<void> exportExcel() async {
  final url = Uri.parse(
    'http://10.0.2.2/pos_api/reports/export_excel.php',
  );
  if (await canLaunchUrl(url)) {
    await launchUrl(url, mode: LaunchMode.externalApplication);
  }
}
