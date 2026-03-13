import 'dart:async';
import 'package:geolocator/geolocator.dart';

Future<Position?> getCurrentLocation() async {
  // تكوينات الانتظار/المهلات
  const serviceCheckTimeout = Duration(seconds: 20);
  const permissionWaitTimeout = Duration(seconds: 12);
  const checkInterval = Duration(seconds: 1);
  const positionTimeout = Duration(seconds: 10);

  // 1. التأكد من أن اللوكيشن مفعّل — انتظر المستخدم حتى يفعّله (حتى حدّ ما)
  bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    print('Location services are disabled. Waiting up to ${serviceCheckTimeout.inSeconds}s for user to enable...');
    final start = DateTime.now();
    while (DateTime.now().difference(start) < serviceCheckTimeout) {
      await Future.delayed(checkInterval);
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (serviceEnabled) {
        print('Location services enabled.');
        break;
      }
    }
    if (!serviceEnabled) {
      print('Location services still disabled after waiting.');
      return null;
    }
  }

  // 2. التحقق من السماح بالصلاحيات
  LocationPermission permission = await Geolocator.checkPermission();

  if (permission == LocationPermission.denied) {
    try {
      // محاولة طلب الإذن مع مهلة معقولة
      permission = await Geolocator.requestPermission().timeout(
        const Duration(seconds: 8),
        onTimeout: () => LocationPermission.denied,
      );
    } catch (e) {
      print('Permission request error or timeout: $e');
      // سننتظر تغيير الحالة لبعض الوقت، فقد يذهب المستخدم لفتح الإعدادات
    }

    if (permission == LocationPermission.denied) {
      print('Permission denied. Waiting up to ${permissionWaitTimeout.inSeconds}s for user to grant...');
      final start = DateTime.now();
      while (DateTime.now().difference(start) < permissionWaitTimeout) {
        await Future.delayed(checkInterval);
        permission = await Geolocator.checkPermission();
        if (permission != LocationPermission.denied && permission != LocationPermission.deniedForever) {
          print('Permission status changed: $permission');
          break;
        }
      }
      if (permission == LocationPermission.denied) {
        print('Permissions still denied after waiting.');
        return null;
      }
    }
  }

  if (permission == LocationPermission.deniedForever) {
    print('Location permissions are permanently denied, we cannot request permissions.');
    return null;
  }

  // 3. جلب الإحداثيات مع محاولتين ووقت أطول لكل محاولة
  for (int attempt = 0; attempt < 2; attempt++) {
    try {
      final pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      ).timeout(positionTimeout);
      return pos;
    } on TimeoutException catch (e) {
      print('Location retrieval timed out (attempt ${attempt + 1}): $e');
      if (attempt == 1) return null;
      await Future.delayed(const Duration(milliseconds: 500));
      continue;
    } catch (e) {
      print('Error getting location (attempt ${attempt + 1}): $e');
      return null;
    }
  }

  return null;
} 
