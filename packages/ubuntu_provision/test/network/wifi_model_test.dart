import 'dart:async';
import 'dart:convert';

import 'package:dbus/dbus.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:ubuntu_provision/services.dart';
import 'package:ubuntu_provision/src/network/connect_model.dart';
import 'package:ubuntu_provision/src/network/wifi_model.dart';

import 'test_network.dart';
import 'wifi_model_test.mocks.dart';

const kTestSsid = [0x55, 0x62, 0x75, 0x6e, 0x74, 0x75];

@GenerateMocks([
  NetworkManagerAccessPoint,
  NetworkManagerActiveConnection,
  NetworkManagerDevice,
  NetworkManagerDeviceWireless,
  NetworkManagerSettingsConnection,
])
void main() {
  late WifiModel model;
  late WifiDevice wifi;
  late AccessPoint accessPoint;
  late NetworkService service;
  late NetworkManagerDevice device;
  late NetworkManagerDeviceWireless wireless;
  late NetworkManagerAccessPoint ap;
  late StreamController<List<String>> serviceChanged;
  late StreamController<List<String>> deviceChanged;
  late StreamController<List<String>> wirelessChanged;
  late StreamController<List<String>> accessPointChanged;

  setUp(() async {
    service = MockNetworkService();
    serviceChanged = StreamController<List<String>>.broadcast(sync: true);
    when(service.propertiesChanged).thenAnswer((_) => serviceChanged.stream);
    when(service.wirelessDevices).thenReturn([]);
    when(service.wirelessEnabled).thenReturn(true);

    device = MockNetworkManagerDevice();
    when(device.udi).thenReturn('test udi');
    when(device.hwAddress).thenReturn('test address');
    deviceChanged = StreamController<List<String>>.broadcast(sync: true);
    when(device.propertiesChanged).thenAnswer((_) => deviceChanged.stream);
    when(device.state).thenReturn(NetworkManagerDeviceState.config);

    ap = MockNetworkManagerAccessPoint();
    accessPointChanged = StreamController<List<String>>.broadcast(sync: true);
    when(ap.propertiesChanged).thenAnswer((_) => accessPointChanged.stream);
    when(ap.ssid).thenReturn(kTestSsid);
    when(ap.hwAddress).thenReturn('test address');

    wireless = MockNetworkManagerDeviceWireless();
    when(device.wireless).thenReturn(wireless);
    wirelessChanged = StreamController<List<String>>.broadcast(sync: true);
    when(wireless.propertiesChanged).thenAnswer((_) => wirelessChanged.stream);
    when(wireless.accessPoints).thenReturn([]);
    when(wireless.activeAccessPoint).thenReturn(null);

    model = WifiModel(service);
    await model.init();
    wifi = WifiDevice(device);
    accessPoint = AccessPoint(ap);
  });

  tearDown(() {
    accessPoint.dispose();
    wifi.dispose();
    model.dispose();
    deviceChanged.close();
    serviceChanged.close();
    wirelessChanged.close();
    accessPointChanged.close();
  });

  test('devices', () async {
    when(service.wirelessDevices).thenReturn([device]);
    serviceChanged.add(['Devices']);

    bool? wasNotified;
    model.addListener(() => wasNotified = true);
    serviceChanged.add(['Devices']);
    expect(wasNotified, isTrue);

    expect(model.devices.single.device, equals(device));
  });

  test('disabled', () async {
    when(service.wirelessEnabled).thenReturn(true);
    expect(model.isEnabled, isTrue);

    when(service.wirelessEnabled).thenReturn(false);
    expect(model.isEnabled, isFalse);
  });

  test('access points', () async {
    when(wireless.accessPoints).thenReturn([ap]);
    wirelessChanged.add(['AccessPoints']);

    bool? wasNotified;
    wifi.addListener(() => wasNotified = true);
    wirelessChanged.add(['AccessPoints']);
    expect(wasNotified, isTrue);

    expect(wifi.accessPoints.single.accessPoint, equals(ap));
  });

  test('select and deselect', () {
    when(service.wirelessDevices).thenReturn([device]);
    serviceChanged.add(['Devices']);

    when(wireless.accessPoints).thenReturn([ap]);
    wirelessChanged.add(['AccessPoints']);
    when(wireless.activeAccessPoint).thenReturn(null);
    when(wireless.requestScan(ssids: [])).thenAnswer((_) async {});

    model.onSelected();
    verify(wireless.requestScan(ssids: [])).called(1);

    model.selectDevice(wifi);
    when(device.state).thenReturn(NetworkManagerDeviceState.prepare);
    expect(model.selectedDevice!.isConnecting, isTrue);

    model.onDeselected();
    verify(device.disconnect()).called(1);

    when(device.state).thenReturn(NetworkManagerDeviceState.activated);
    expect(model.selectedDevice!.isConnecting, isFalse);

    model.onDeselected();
    verifyNever(device.disconnect());
  });

  test('select', () {
    when(service.wirelessDevices).thenReturn([device]);
    serviceChanged.add(['Devices']);

    expect(model.selectedDevice, isNull);

    var wasNotified = false;
    model.addListener(() => wasNotified = true);

    model.selectDevice(wifi);
    expect(model.selectedDevice, isNotNull);
    expect(model.isSelectedDevice(wifi), isTrue);
    expect(model.selectedDevice, equals(wifi));
    expect(wasNotified, isTrue);

    wasNotified = false;
    wifi.addListener(() => wasNotified = true);

    wifi.selectAccessPoint(accessPoint);
    expect(wifi.selectedAccessPoint, isNotNull);
    expect(wifi.isSelectedAccessPoint(accessPoint), isTrue);
    expect(wifi.selectedAccessPoint, equals(accessPoint));
    expect(wasNotified, isTrue);

    wasNotified = false;

    wifi.selectAccessPoint(null);
    expect(wifi.selectedAccessPoint, isNull);
    expect(wasNotified, isTrue);

    wasNotified = false;

    model.selectDevice(null);
    expect(model.selectedDevice, isNull);
    expect(wasNotified, isTrue);
  });

  test('state', () {
    when(wireless.accessPoints).thenReturn([ap]);
    wirelessChanged.add(['AccessPoints']);

    expect(model.connectMode, equals(ConnectMode.wifi));

    expect(model.canConnect, isFalse);
    expect(model.isConnecting, isFalse);
    expect(model.isConnected, isFalse);

    model.selectDevice(wifi);
    wifi.selectAccessPoint(wifi.accessPoints.first);

    when(device.state).thenReturn(NetworkManagerDeviceState.disconnected);

    expect(model.canConnect, isTrue);
    expect(model.isConnecting, isFalse);
    expect(model.isConnected, isFalse);

    when(device.state).thenReturn(NetworkManagerDeviceState.config);

    expect(model.canConnect, isTrue);
    expect(model.isConnecting, isTrue);
    expect(model.isConnected, isFalse);

    when(device.state).thenReturn(NetworkManagerDeviceState.activated);
    when(wireless.activeAccessPoint).thenReturn(ap);

    expect(model.canConnect, isFalse);
    expect(model.isConnecting, isFalse);
    expect(model.isConnected, isTrue);
  });

  test('connected to a weaker access point sharing the SSID', () {
    final strong = ap;
    when(strong.strength).thenReturn(80);
    when(strong.hwAddress).thenReturn('aa:aa');

    final weak = MockNetworkManagerAccessPoint();
    when(weak.propertiesChanged).thenAnswer((_) => accessPointChanged.stream);
    when(weak.ssid).thenReturn(kTestSsid);
    when(weak.hwAddress).thenReturn('bb:bb');
    when(weak.strength).thenReturn(40);

    when(wireless.accessPoints).thenReturn([strong, weak]);
    wirelessChanged.add(['AccessPoints']);

    model.selectDevice(wifi);
    wifi.selectAccessPoint(wifi.accessPoints.first);

    // NetworkManager associates with the weaker BSSID of the same network
    when(device.state).thenReturn(NetworkManagerDeviceState.activated);
    when(wireless.activeAccessPoint).thenReturn(weak);
    wirelessChanged.add(['ActiveAccessPoint']);

    expect(wifi.activeAccessPoint?.accessPoint, equals(weak));
    expect(model.isConnected, isTrue);
    expect(model.canConnect, isFalse);
  });

  test('keeps the selected access point when a same-SSID one gets stronger',
      () {
    final first = ap;
    when(first.strength).thenReturn(60);
    when(first.hwAddress).thenReturn('aa:aa');

    final second = MockNetworkManagerAccessPoint();
    when(second.propertiesChanged).thenAnswer((_) => accessPointChanged.stream);
    when(second.ssid).thenReturn(kTestSsid);
    when(second.hwAddress).thenReturn('bb:bb');
    when(second.strength).thenReturn(55);

    when(wireless.accessPoints).thenReturn([first, second]);
    wirelessChanged.add(['AccessPoints']);

    model.selectDevice(wifi);
    wifi.selectAccessPoint(wifi.accessPoints.single);
    expect(wifi.selectedAccessPoint?.accessPoint, equals(first));

    when(second.strength).thenReturn(65);
    wirelessChanged.add(['AccessPoints']);

    expect(wifi.selectedAccessPoint?.accessPoint, equals(first));
  });

  test('reselects a same-SSID access point when the selected one vanishes', () {
    final first = ap;
    when(first.strength).thenReturn(60);
    when(first.hwAddress).thenReturn('aa:aa');

    final second = MockNetworkManagerAccessPoint();
    when(second.propertiesChanged).thenAnswer((_) => accessPointChanged.stream);
    when(second.ssid).thenReturn(kTestSsid);
    when(second.hwAddress).thenReturn('bb:bb');
    when(second.strength).thenReturn(55);

    when(wireless.accessPoints).thenReturn([first, second]);
    wirelessChanged.add(['AccessPoints']);

    model.selectDevice(wifi);
    wifi.selectAccessPoint(wifi.accessPoints.single);
    expect(wifi.selectedAccessPoint?.accessPoint, equals(first));

    // the selected AP leaves the scan results, the network is still reachable
    when(wireless.accessPoints).thenReturn([second]);
    wirelessChanged.add(['AccessPoints']);

    expect(wifi.selectedAccessPoint?.accessPoint, equals(second));
    expect(model.canConnect, isTrue);
  });

  test('lists distinct SSIDs that decode to the same name separately', () {
    const ssidA = [0x6e, 0x65, 0x74, 0xff];
    const ssidB = [0x6e, 0x65, 0x74, 0xfe];

    final first = ap;
    when(first.ssid).thenReturn(ssidA);
    when(first.strength).thenReturn(60);
    when(first.hwAddress).thenReturn('aa:aa');

    final second = MockNetworkManagerAccessPoint();
    when(second.propertiesChanged).thenAnswer((_) => accessPointChanged.stream);
    when(second.ssid).thenReturn(ssidB);
    when(second.hwAddress).thenReturn('bb:bb');
    when(second.strength).thenReturn(55);

    when(wireless.accessPoints).thenReturn([first, second]);
    wirelessChanged.add(['AccessPoints']);

    expect(wifi.accessPoints, hasLength(2));
    expect(wifi.accessPoints.first.name, equals(wifi.accessPoints.last.name));
    expect(
      wifi.accessPoints.map((a) => a.ssid),
      unorderedEquals([ssidA, ssidB]),
    );
  });

  test('does not reselect a different SSID that decodes to the same name', () {
    const ssidA = [0x6e, 0x65, 0x74, 0xff];
    const ssidB = [0x6e, 0x65, 0x74, 0xfe];

    final first = ap;
    when(first.ssid).thenReturn(ssidA);
    when(first.strength).thenReturn(60);
    when(first.hwAddress).thenReturn('aa:aa');

    final second = MockNetworkManagerAccessPoint();
    when(second.propertiesChanged).thenAnswer((_) => accessPointChanged.stream);
    when(second.ssid).thenReturn(ssidB);
    when(second.hwAddress).thenReturn('bb:bb');
    when(second.strength).thenReturn(55);

    when(wireless.accessPoints).thenReturn([first, second]);
    wirelessChanged.add(['AccessPoints']);

    model.selectDevice(wifi);
    expect(wifi.accessPoints, hasLength(2));
    expect(wifi.accessPoints.first.name, equals(wifi.accessPoints.last.name));

    wifi.selectAccessPoint(wifi.accessPoints.first);
    expect(wifi.selectedAccessPoint?.accessPoint, equals(first));

    when(wireless.accessPoints).thenReturn([second]);
    wirelessChanged.add(['AccessPoints']);

    expect(wifi.selectedAccessPoint, isNull);
  });

  test('is not connected to a different SSID with the same decoded name', () {
    const ssidA = [0x6e, 0x65, 0x74, 0xff];
    const ssidB = [0x6e, 0x65, 0x74, 0xfe];

    final selected = ap;
    when(selected.ssid).thenReturn(ssidA);
    when(selected.hwAddress).thenReturn('aa:aa');
    when(selected.strength).thenReturn(60);

    final other = MockNetworkManagerAccessPoint();
    when(other.propertiesChanged).thenAnswer((_) => accessPointChanged.stream);
    when(other.ssid).thenReturn(ssidB);
    when(other.hwAddress).thenReturn('bb:bb');
    when(other.strength).thenReturn(55);

    when(wireless.accessPoints).thenReturn([selected, other]);
    wirelessChanged.add(['AccessPoints']);

    model.selectDevice(wifi);
    wifi.selectAccessPoint(wifi.accessPoints.first);
    expect(wifi.selectedAccessPoint?.accessPoint, equals(selected));

    when(device.state).thenReturn(NetworkManagerDeviceState.activated);
    when(wireless.activeAccessPoint).thenReturn(other);
    wirelessChanged.add(['ActiveAccessPoint']);

    expect(wifi.selectedAccessPoint?.accessPoint, equals(selected));
    expect(wifi.activeAccessPoint?.accessPoint, equals(other));
    expect(model.isConnected, isFalse);
  });

  test('find access point compares raw SSID bytes', () {
    when(ap.ssid).thenReturn([0x6e, 0xff]);
    when(wireless.accessPoints).thenReturn([ap]);
    wirelessChanged.add(['AccessPoints']);

    // decodes to the same name as the malformed SSID, but is a different SSID
    expect(wifi.findAccessPoint('n\uFFFD'), isNull);
    expect(wifi.accessPoints.single.name, equals('n\uFFFD'));

    when(ap.ssid).thenReturn([0x6e, 0x65, 0x74]);
    wirelessChanged.add(['AccessPoints']);
    expect(wifi.findAccessPoint('net'), isNotNull);
  });

  test('notifies when the device state changes', () {
    when(wireless.accessPoints).thenReturn([ap]);
    wirelessChanged.add(['AccessPoints']);
    model.selectDevice(wifi);
    wifi.selectAccessPoint(wifi.accessPoints.first);

    when(device.state).thenReturn(NetworkManagerDeviceState.config);
    expect(model.isConnecting, isTrue);

    var wasNotified = false;
    model.addListener(() => wasNotified = true);
    wifi.addListener(() => wasNotified = true);

    when(device.state).thenReturn(NetworkManagerDeviceState.disconnected);
    deviceChanged.add(['State']);

    expect(wasNotified, isTrue);
  });

  test('notifies on wireless changes after the device was updated', () {
    when(service.wirelessDevices).thenReturn([device]);
    serviceChanged.add(['Devices']);
    final modelDevice = model.devices.single;

    // a new D-Bus device object with the same wireless interface
    final updated = MockNetworkManagerDevice();
    when(updated.udi).thenReturn('test udi');
    when(updated.hwAddress).thenReturn('test address');
    when(updated.propertiesChanged).thenAnswer((_) => deviceChanged.stream);
    when(updated.state).thenReturn(NetworkManagerDeviceState.config);
    when(updated.wireless).thenReturn(wireless);
    when(service.wirelessDevices).thenReturn([updated]);
    serviceChanged.add(['Devices']);

    var wasNotified = false;
    modelDevice.addListener(() => wasNotified = true);
    when(wireless.accessPoints).thenReturn([ap]);
    wirelessChanged.add(['AccessPoints']);

    expect(wasNotified, isTrue);
  });

  test('keeps the device instance for the same hwAddress', () {
    when(service.wirelessDevices).thenReturn([device]);
    serviceChanged.add(['Devices']);
    final modelDevice = model.devices.single;
    model.selectDevice(modelDevice);

    // a new D-Bus object for a device, as NetworkManager creates on restart
    MockNetworkManagerDevice mockDevice(String hwAddress) {
      final mock = MockNetworkManagerDevice();
      when(mock.udi).thenReturn('test udi');
      when(mock.hwAddress).thenReturn(hwAddress);
      when(mock.propertiesChanged).thenAnswer((_) => deviceChanged.stream);
      when(mock.state).thenReturn(NetworkManagerDeviceState.disconnected);
      when(mock.wireless).thenReturn(wireless);
      return mock;
    }

    // the device is updated without leaving the device list
    final updated = mockDevice('test address');
    when(service.wirelessDevices).thenReturn([updated]);
    serviceChanged.add(['Devices']);

    expect(model.devices.single, same(modelDevice));
    // it is the same instance, but tracks the new D-Bus object
    expect(modelDevice.device, same(updated));
    expect(model.selectedDevice, same(modelDevice));

    // the device leaves the device list and comes back
    when(service.wirelessDevices).thenReturn([]);
    serviceChanged.add(['Devices']);
    expect(model.devices, isEmpty);

    final readded = mockDevice('test address');
    when(service.wirelessDevices).thenReturn([readded]);
    serviceChanged.add(['Devices']);

    expect(model.devices.single, same(modelDevice));

    // a device with another hwAddress gets an instance of its own
    final other = mockDevice('other address');
    when(service.wirelessDevices).thenReturn([other]);
    serviceChanged.add(['Devices']);

    expect(model.devices.single, isNot(same(modelDevice)));
  });

  test('available connection', () async {
    when(device.activeConnection).thenReturn(null);
    when(wireless.accessPoints).thenReturn([ap]);
    wirelessChanged.add(['AccessPoints']);

    model.selectDevice(wifi);
    wifi.selectAccessPoint(wifi.accessPoints.first);

    final connection = MockNetworkManagerSettingsConnection();
    when(device.availableConnections).thenReturn([connection]);
    when(
      service.addAndActivateConnection(
        device: wifi.device,
        connection: {},
        accessPoint: ap,
      ),
    ).thenAnswer((_) async => MockNetworkManagerActiveConnection());

    final settings = <String, Map<String, DBusValue>>{
      '802-11-wireless': <String, DBusValue>{
        'ssid': DBusArray.byte(kTestSsid),
      },
    };
    when(connection.getSettings()).thenAnswer((_) => Future.value(settings));

    // open
    when(ap.flags).thenReturn([]);
    await model.connect();
    verify(
      service.addAndActivateConnection(
        device: wifi.device,
        connection: {},
        accessPoint: ap,
      ),
    );

    // closed
    when(ap.flags).thenReturn([NetworkManagerWifiAccessPointFlag.privacy]);
    await model.connect();
    verify(
      service.addAndActivateConnection(
        device: wifi.device,
        connection: {},
        accessPoint: ap,
      ),
    );
  });

  test('periodic scanning', () async {
    when(service.wirelessDevices).thenReturn([device]);
    serviceChanged.add(['Devices']);

    when(wireless.lastScan).thenReturn(1);
    when(wireless.requestScan(ssids: [])).thenAnswer((_) async => null);

    fakeAsync((async) {
      model.startPeriodicScanning();
      verify(wireless.requestScan(ssids: [])).called(1);

      for (var i = 0; i < 3; ++i) {
        async.elapse(kWifiScanInterval);
        verify(wireless.requestScan(ssids: [])).called(1);
      }

      model.stopPeriodicScanning();
      async.elapse(kWifiScanInterval);
      verifyNever(wireless.requestScan(ssids: []));
    });
  });

  test('request scan', () async {
    when(service.wirelessDevices).thenReturn([device]);
    serviceChanged.add(['Devices']);

    when(wireless.lastScan).thenReturn(1);
    when(wireless.requestScan(ssids: [kTestSsid]))
        .thenAnswer((_) async => null);

    final ssid = String.fromCharCodes(kTestSsid);

    unawaited(
      fakeAsync((async) async {
        final timeout = model.requestScan(ssid: ssid);
        expect(model.devices.first.lastScan, -1);
        expect(model.devices.first.scanning, isTrue);
        verify(wireless.lastScan).called(1);
        verify(wireless.requestScan(ssids: [kTestSsid])).called(1);

        async.elapse(kWifiScanTimeout);
        await timeout;
        expect(model.devices.first.lastScan, -1);
        expect(model.devices.first.scanning, isFalse);
        verify(wireless.lastScan).called(1);
        verify(wireless.requestScan(ssids: [kTestSsid])).called(1);
      }),
    );

    final scan = model.requestScan(ssid: ssid);
    wirelessChanged.add(['LastScan']);
    await scan;
    expect(model.devices.first.lastScan, 1);
    expect(model.devices.first.scanning, isFalse);
    verify(wireless.lastScan).called(2);
    verify(wireless.requestScan(ssids: [kTestSsid])).called(2);
  });

  test('request scan sends the SSID as UTF-8 bytes', () {
    when(service.wirelessDevices).thenReturn([device]);
    serviceChanged.add(['Devices']);

    final ssids = [utf8.encode('caf\u00e9 \u20ac')];
    when(wireless.requestScan(ssids: ssids)).thenAnswer((_) async => null);

    unawaited(model.requestScan(ssid: 'caf\u00e9 \u20ac'));
    verify(wireless.requestScan(ssids: ssids)).called(1);
  });

  test('access point properties', () async {
    when(ap.hwAddress).thenReturn('hw address');
    when(ap.flags).thenReturn([]);
    when(ap.strength).thenReturn(50);

    expect(accessPoint.hwAddress, equals('hw address'));
    expect(accessPoint.isOpen, isTrue);
    expect(accessPoint.strength, equals(50));

    bool? wasNotified;
    accessPoint.addListener(() => wasNotified = true);
    accessPointChanged.add(['Strength']);
    expect(wasNotified, isTrue);
  });

  test('active access point', () {
    when(wireless.accessPoints).thenReturn([ap]);
    wirelessChanged.add(['AccessPoints']);
    when(wireless.activeAccessPoint).thenReturn(null);
    expect(wifi.activeAccessPoint, isNull);
    expect(wifi.isActiveAccessPoint(accessPoint), isFalse);

    when(wireless.activeAccessPoint).thenReturn(ap);
    expect(wifi.activeAccessPoint, isNotNull);
    expect(wifi.isActiveAccessPoint(accessPoint), isTrue);
  });

  test('find access point', () {
    when(wireless.accessPoints).thenReturn([ap]);
    wirelessChanged.add(['AccessPoints']);

    final ap1 = wifi.findAccessPoint(String.fromCharCodes(kTestSsid.reversed));
    expect(ap1, isNull);

    final ap2 = wifi.findAccessPoint(String.fromCharCodes(kTestSsid));
    expect(ap2, isNotNull);
  });

  test('enable', () async {
    when(service.setWirelessEnabled(true)).thenAnswer((_) async {});

    unawaited(model.enable());
    verify(service.setWirelessEnabled(true)).called(1);
  });

  test('cleanup model', () async {
    when(service.wirelessDevices).thenReturn([device]);

    var wasNotified = false;
    model.addListener(() => wasNotified = true);

    serviceChanged.add(['Devices']);
    expect(wasNotified, isTrue);

    wasNotified = false;
    await model.cleanup();

    serviceChanged.add(['Devices']);
    expect(wasNotified, isFalse);

    wasNotified = false;
    await model.init();

    serviceChanged.add(['Devices']);
    expect(wasNotified, isTrue);
  });

  test('cleanup access point', () {
    var wasNotified = false;
    accessPoint.addListener(() => wasNotified = true);

    accessPointChanged.add(['Strength']);
    expect(wasNotified, isTrue);

    wasNotified = false;
    accessPoint.cleanup();

    accessPointChanged.add(['Strength']);
    expect(wasNotified, isFalse);

    wasNotified = false;
    accessPoint.init();

    accessPointChanged.add(['Strength']);
    expect(wasNotified, isTrue);
  });
}
