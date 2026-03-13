import 'dart:io' show Platform;
import 'package:url_launcher/url_launcher.dart';

class GFunOpenMap {
  static Future<void> openMapAt({
    required double lat,
    required double lng,
    String? label,
  }) async {
    final encodedLabel = Uri.encodeComponent(label ?? 'Location');

    // iOS Google Maps URL scheme
    final iosGmaps = Uri.parse(
        'comgooglemaps://?q=$lat,$lng($encodedLabel)&center=$lat,$lng&zoom=14');
    // iOS Apple Maps fallback
    final iosApple =
        Uri.parse('http://maps.apple.com/?ll=$lat,$lng&q=$encodedLabel');

    // Android Google Maps geo scheme
    final androidGeo =
        Uri.parse('geo:$lat,$lng?q=$lat,$lng($encodedLabel)&z=14');

    // Universal web fallback
    final webGmaps =
        Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lng');

    if (Platform.isIOS) {
      if (await canLaunchUrl(iosGmaps)) {
        await launchUrl(iosGmaps);
      } else if (await canLaunchUrl(iosApple)) {
        await launchUrl(iosApple);
      } else {
        await launchUrl(webGmaps, mode: LaunchMode.externalApplication);
      }
    } else {
      if (await canLaunchUrl(androidGeo)) {
        await launchUrl(androidGeo);
      } else {
        await launchUrl(webGmaps, mode: LaunchMode.externalApplication);
      }
    }
  }

  Future<void> openDirectionsTo({
    required double lat,
    required double lng,
    String mode = 'd',
    String? label,
  }) async {
    final encodedLabel = Uri.encodeComponent(label ?? 'Destination');

    // Android Google Maps navigation intent
    final androidNav =
        Uri.parse('google.navigation:q=$lat,$lng($encodedLabel)&mode=$mode');

    // iOS Google Maps scheme for directions
    // modes: driving/walking/transit/bicycling
    final iosMode = {
          'd': 'driving',
          'w': 'walking',
          't': 'transit',
          'b': 'bicycling',
        }[mode] ??
        'driving';
    final iosGmaps =
        Uri.parse('comgooglemaps://?daddr=$lat,$lng&directionsmode=$iosMode');

    // iOS Apple Maps directions fallback
    final iosApple =
        Uri.parse('http://maps.apple.com/?daddr=$lat,$lng&dirflg=$mode');

    // Web fallback (Google Maps directions)
    final web = Uri.parse(
        'https://www.google.com/maps/dir/?api=1&destination=$lat,$lng&travelmode=$iosMode');

    if (Platform.isIOS) {
      if (await canLaunchUrl(iosGmaps)) {
        await launchUrl(iosGmaps);
      } else if (await canLaunchUrl(iosApple)) {
        await launchUrl(iosApple);
      } else {
        await launchUrl(web, mode: LaunchMode.externalApplication);
      }
    } else {
      if (await canLaunchUrl(androidNav)) {
        await launchUrl(androidNav);
      } else {
        await launchUrl(web, mode: LaunchMode.externalApplication);
      }
    }
  }
}
