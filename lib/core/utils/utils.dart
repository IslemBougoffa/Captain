// import 'package:nbde_part_one/presentation/widgets/loading/loading_widget.dart';
//
// void loading({required bool show}) {
//   LoadingOverlayManager loader = LoadingOverlayManager();
//   if (show) {
//     loader.show();
//   } else {
//     loader.hide();
//   }
// }
import 'package:url_launcher/url_launcher.dart';

const screenHeight = 932.0;
const screenWidth = 430.0;

Future<void> makePhoneCall(String phoneNumber) async {
  final Uri callUri = Uri(scheme: 'tel', path: phoneNumber);
  if (await canLaunchUrl(callUri)) {
    await launchUrl(callUri, mode: LaunchMode.externalApplication);
  }
}

String getMaskedInput(String userInput) {
  final input = userInput.trim();
  final isPhone = RegExp(r'^\d{8,15}$').hasMatch(input);

  if (isPhone) {
    if (input.length <= 2) return input;
    final lastTwo = input.substring(input.length - 2);
    return '*** *** **$lastTwo';
  } else if (input.contains('@')) {
    final parts = input.split('@');
    final name = parts[0];
    final domain = parts.length > 1 ? parts[1] : '';

    if (name.length <= 2) {
      return '${name[0]}***@$domain';
    } else {
      return '${name[0]}***${name[name.length - 1]}@$domain';
    }
  }
  return input;
}
