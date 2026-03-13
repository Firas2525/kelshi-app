import 'package:super_app/app.dart';
import 'package:url_launcher/url_launcher.dart';

class GFunPhone {
  final String phoneNumber;

  GFunPhone({required this.phoneNumber});

  Future<void> makePhoneCall() async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      App.snackBar(body: 'Could not launch $phoneNumber', isSucess: false);
    }
  }

  Future<void> openWhatsApp({
    String message = '',
  }) async {
    final cleanPhoneNumber = phoneNumber.replaceAll(RegExp(r'[\s+()-]'), '');
    final url = Uri.parse(
      'whatsapp://send?phone=$cleanPhoneNumber&text=${Uri.encodeComponent(message)}',
    );

    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(
          url,
          mode: LaunchMode.externalApplication, // Opens WhatsApp directly
        );
      } else {
        App.snackBar(body: 'WhatsApp is not installed', isSucess: false);
      }
    } catch (e) {
      App.snackBar(body: 'Error opening WhatsApp: $e', isSucess: false);
    }
  }
}
