import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_p2p_connection/flutter_p2p_connection.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:nearby_connections/nearby_connections.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:zplit/core/services/bluetooth_service.dart';

class MockNearby extends Mock implements Nearby {}

class MockDeviceInfoPlugin extends Mock implements DeviceInfoPlugin {}

class MockAndroidDeviceInfo extends Mock implements AndroidDeviceInfo {}

class MockAndroidBuildVersion extends Mock implements AndroidBuildVersion {}

class MockFlutterP2pHost extends Mock implements FlutterP2pHost {}

void main() {
  late MockNearby mockNearby;
  late MockDeviceInfoPlugin mockDeviceInfo;
  late MockAndroidDeviceInfo mockAndroidInfo;
  late MockAndroidBuildVersion mockBuildVersion;
  late MockFlutterP2pHost mockProbe;

  setUp(() {
    mockNearby = MockNearby();
    mockDeviceInfo = MockDeviceInfoPlugin();
    mockAndroidInfo = MockAndroidDeviceInfo();
    mockBuildVersion = MockAndroidBuildVersion();
    mockProbe = MockFlutterP2pHost();

    when(() => mockAndroidInfo.version).thenReturn(mockBuildVersion);
    when(() => mockDeviceInfo.androidInfo).thenAnswer((_) async => mockAndroidInfo);
  });

  group('permissionsForAndroidSdk', () {
    test('requests only location on Android 11 and below (API <= 30)', () {
      expect(
        BluetoothTransportService.permissionsForAndroidSdk(30),
        [Permission.locationWhenInUse],
      );
      expect(
        BluetoothTransportService.permissionsForAndroidSdk(29),
        [Permission.locationWhenInUse],
      );
    });

    test('omits nearbyWifiDevices on Android 12 (API 31-32)', () {
      final expected = [
        Permission.bluetoothAdvertise,
        Permission.bluetoothConnect,
        Permission.bluetoothScan,
        Permission.locationWhenInUse,
      ];
      expect(BluetoothTransportService.permissionsForAndroidSdk(31), expected);
      expect(BluetoothTransportService.permissionsForAndroidSdk(32), expected);
    });

    test('includes nearbyWifiDevices on Android 13+ (API >= 33)', () {
      final expected = [
        Permission.bluetoothAdvertise,
        Permission.bluetoothConnect,
        Permission.bluetoothScan,
        Permission.locationWhenInUse,
        Permission.nearbyWifiDevices,
      ];
      expect(BluetoothTransportService.permissionsForAndroidSdk(33), expected);
      expect(BluetoothTransportService.permissionsForAndroidSdk(34), expected);
    });
  });

  group('ensurePermissions', () {
    test('Android 12 (API 31) does not request nearbyWifiDevices and succeeds when granted', () async {
      when(() => mockBuildVersion.sdkInt).thenReturn(31);
      late List<Permission> requested;

      final service = BluetoothTransportService(
        nearby: mockNearby,
        deviceInfo: mockDeviceInfo,
        isAndroid: true,
        requestPermissions: (perms) async {
          requested = perms;
          return {for (final p in perms) p: PermissionStatus.granted};
        },
        serviceProbe: mockProbe,
      );

      final result = await service.ensurePermissions();

      expect(result, isTrue);
      expect(requested, isNot(contains(Permission.nearbyWifiDevices)));
      expect(requested, [
        Permission.bluetoothAdvertise,
        Permission.bluetoothConnect,
        Permission.bluetoothScan,
        Permission.locationWhenInUse,
      ]);
    });

    test('Android 13 (API 33) requests nearbyWifiDevices and returns false if denied', () async {
      when(() => mockBuildVersion.sdkInt).thenReturn(33);
      late List<Permission> requested;

      final service = BluetoothTransportService(
        nearby: mockNearby,
        deviceInfo: mockDeviceInfo,
        isAndroid: true,
        requestPermissions: (perms) async {
          requested = perms;
          return {
            for (final p in perms)
              p: p == Permission.nearbyWifiDevices
                  ? PermissionStatus.denied
                  : PermissionStatus.granted,
          };
        },
        serviceProbe: mockProbe,
      );

      final result = await service.ensurePermissions();

      expect(result, isFalse);
      expect(requested, contains(Permission.nearbyWifiDevices));
    });

    test('non-Android requests Permission.bluetooth', () async {
      late List<Permission> requested;

      final service = BluetoothTransportService(
        nearby: mockNearby,
        deviceInfo: mockDeviceInfo,
        isAndroid: false,
        requestPermissions: (perms) async {
          requested = perms;
          return {for (final p in perms) p: PermissionStatus.granted};
        },
        serviceProbe: mockProbe,
      );

      final result = await service.ensurePermissions();

      expect(result, isTrue);
      expect(requested, [Permission.bluetooth]);
      verifyNever(() => mockDeviceInfo.androidInfo);
    });
  });

  group('ensureServicesEnabled', () {
    test('returns true without prompting when Wi-Fi, Location, and Bluetooth are on', () async {
      when(() => mockProbe.checkWifiEnabled()).thenAnswer((_) async => true);
      when(() => mockProbe.checkLocationEnabled()).thenAnswer((_) async => true);
      when(() => mockProbe.checkBluetoothEnabled()).thenAnswer((_) async => true);

      final service = BluetoothTransportService(
        nearby: mockNearby,
        deviceInfo: mockDeviceInfo,
        isAndroid: true,
        serviceProbe: mockProbe,
      );

      expect(await service.ensureServicesEnabled(), isTrue);
      verifyNever(() => mockProbe.enableWifiServices());
      verifyNever(() => mockProbe.enableLocationServices());
      verifyNever(() => mockProbe.enableBluetoothServices());
    });

    test('prompts to enable disabled services and returns true if user enables them', () async {
      var wifiCalls = 0;
      var locCalls = 0;
      var btCalls = 0;

      when(() => mockProbe.checkWifiEnabled()).thenAnswer((_) async => ++wifiCalls > 1);
      when(() => mockProbe.checkLocationEnabled()).thenAnswer((_) async => ++locCalls > 1);
      when(() => mockProbe.checkBluetoothEnabled()).thenAnswer((_) async => ++btCalls > 1);
      when(() => mockProbe.enableWifiServices()).thenAnswer((_) async => true);
      when(() => mockProbe.enableLocationServices()).thenAnswer((_) async => true);
      when(() => mockProbe.enableBluetoothServices()).thenAnswer((_) async => true);

      final service = BluetoothTransportService(
        nearby: mockNearby,
        deviceInfo: mockDeviceInfo,
        isAndroid: true,
        serviceProbe: mockProbe,
      );

      expect(await service.ensureServicesEnabled(), isTrue);
      verify(() => mockProbe.enableWifiServices()).called(1);
      verify(() => mockProbe.enableLocationServices()).called(1);
      verify(() => mockProbe.enableBluetoothServices()).called(1);
    });

    test('returns false if a required service remains off after prompting', () async {
      when(() => mockProbe.checkWifiEnabled()).thenAnswer((_) async => true);
      when(() => mockProbe.checkLocationEnabled()).thenAnswer((_) async => true);
      when(() => mockProbe.checkBluetoothEnabled()).thenAnswer((_) async => false);
      when(() => mockProbe.enableBluetoothServices()).thenAnswer((_) async => false);

      final service = BluetoothTransportService(
        nearby: mockNearby,
        deviceInfo: mockDeviceInfo,
        isAndroid: true,
        serviceProbe: mockProbe,
      );

      expect(await service.ensureServicesEnabled(), isFalse);
      verify(() => mockProbe.enableBluetoothServices()).called(1);
    });

    test('returns true on non-Android without invoking probe', () async {
      final service = BluetoothTransportService(
        nearby: mockNearby,
        deviceInfo: mockDeviceInfo,
        isAndroid: false,
        serviceProbe: mockProbe,
      );

      expect(await service.ensureServicesEnabled(), isTrue);
      verifyZeroInteractions(mockProbe);
    });
  });
}
