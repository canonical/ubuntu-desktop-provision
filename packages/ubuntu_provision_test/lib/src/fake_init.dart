// ignore_for_file: invalid_use_of_visible_for_testing_member

import 'dart:io';

import 'package:dbus/dbus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gsettings/gsettings.dart';
import 'package:provd_client/provd_client.dart' as provd;
import 'package:ubuntu_init/ubuntu_init.dart';
import 'package:ubuntu_provision/ubuntu_provision.dart';
import 'package:ubuntu_service/ubuntu_service.dart';
import 'package:ubuntu_utils/ubuntu_utils.dart';

Future<void> registerFakeInitServices({
  Identity identity = const Identity(),
  List<String> locale = const ['LANG=C.UTF-8'],
  KeyboardSetting keyboard = const KeyboardSetting(layout: 'us'),
  String timezone = 'Etc/UTC',
  bool hasOledDisplay = false,
}) async {
  final tempDir = Directory.systemTemp.createTempSync('ubuntu_init-');
  addTearDown(() => tempDir.deleteSync(recursive: true));

  final server = FakeDBusServer(
    timezone: timezone,
  );
  addTearDown(server.close);
  final address = await server.start(tempDir);

  final client = DBusClient(address);
  addTearDown(client.close);

  final keyfileFile = File('${tempDir.path}/gsettings.ini')
    ..writeAsStringSync('''
[org/gnome/desktop/interface]
gtk-theme='Yaru'
color-scheme='default'
''');
  final keyfile = GSettingsKeyfileBackend(file: keyfileFile);
  registerService<GdmService>(
    () => ProvdGdmService(client: _FakeProvdGdmClient()),
  );
  registerServiceFactory<GSettings, String>(
    (s) => GSettings(s, backend: keyfile),
  );
  registerService<AppearanceService>(GtkAppearanceService.new);
  registerService<DisplayService>(
    () => DrmDisplayService(probe: () => hasOledDisplay),
  );

  registerService<AccessibilityService>(
    () => ProvdAccessibilityService(client: _FakeProvdAccessibilityClient()),
  );
  registerService<IdentityService>(
    () => ProvdIdentityService(client: FakeProvdUserClient()),
  );
  registerService<KeyboardService>(
    () => ProvdKeyboardService(client: _FakeProvdKeyboardClient()),
  );
  registerService<LocaleService>(
    () => ProvdLocaleService(client: _FakeProvdLocaleClient()),
  );
  registerService<NetworkService>(() => NetworkService(bus: client));
  registerService<PrivacyService>(FakePrivacyService.new);
  registerService<ProductService>(_FakeProductService.new);
  registerService<ProvdTelemetryService>(
    () => ProvdTelemetryService(client: _FakeProvdTelemetryClient()),
  );
  registerService<TimezoneService>(
    () => ProvdTimezoneService(client: _FakeProvdTimezoneClient()),
  );
  registerService<ProService>(
    () => ProvdProService(client: _FakeProvdProClient()),
  );
  registerService<UrlLauncher>(_FakeUrlLauncher.new);
  addTearDown(() async {
    await tryGetService<AppearanceService>()?.close();
    await resetAllServices();
  });
}

class FakeDBusServer extends DBusServer {
  FakeDBusServer({
    required this.timezone,
  }) {
    _dconf = _FakeDConfObject(this);
    _network = _FakeXdgNetworkManagerObject(this);
    _timedate = _FakeXdgTimedateObject(this);
    _gdmSession = _FakeGdmSessionObject(this);
  }

  late final DBusClient _client;
  late final _FakeDConfObject _dconf;
  late final _FakeXdgNetworkManagerObject _network;
  late final _FakeXdgTimedateObject _timedate;
  late final _FakeGdmSessionObject _gdmSession;

  String timezone;

  Future<DBusAddress> start(Directory dir) async {
    final address = await listenAddress(DBusAddress.unix(dir: dir));
    _client = DBusClient(address);

    await _client.requestName('ca.desrt.dconf');
    await _client.requestName('ca.desrt.dconf.Writer');
    await _client.registerObject(_dconf);

    await _client.requestName('org.freedesktop');
    await _client.registerObject(
      DBusObject(DBusObjectPath('/org/freedesktop'), isObjectManager: true),
    );

    await _client.requestName('org.freedesktop.NetworkManager');
    await _client.registerObject(_network);

    await _client.requestName('org.freedesktop.timedate1');
    await _client.registerObject(_timedate);

    await _client.requestName('org.gnome.DisplayManager.UserVerifier');
    await _client.requestName('org.gnome.DisplayManager.Greeter');
    await _client.registerObject(_gdmSession);

    return address;
  }

  @override
  Future<void> close() async {
    await _client.close();
    return super.close();
  }
}

class _FakeDConfObject extends DBusObject {
  _FakeDConfObject(this.server)
      : super(DBusObjectPath('/ca/desrt/dconf/Writer/user'));

  final FakeDBusServer server;

  @override
  Future<DBusMethodResponse> handleMethodCall(DBusMethodCall methodCall) async {
    assert(methodCall.interface == 'ca.desrt.dconf.Writer');
    switch (methodCall.name) {
      case 'Change':
        return DBusMethodSuccessResponse([const DBusString('tag')]);
      default:
        return DBusMethodErrorResponse.unknownMethod();
    }
  }
}

class _FakeXdgNetworkManagerObject extends DBusObject {
  _FakeXdgNetworkManagerObject(this.server)
      : super(DBusObjectPath('/org/freedesktop/NetworkManager'));

  final FakeDBusServer server;

  @override
  Future<DBusMethodResponse> getAllProperties(String interface) async {
    assert(interface == 'org.freedesktop.NetworkManager');
    return DBusGetAllPropertiesResponse({});
  }

  @override
  Future<DBusMethodResponse> getProperty(String interface, String name) async {
    assert(interface == 'org.freedesktop.NetworkManager');
    switch (name) {
      default:
        return DBusMethodErrorResponse.unknownProperty();
    }
  }

  @override
  Future<DBusMethodResponse> handleMethodCall(DBusMethodCall methodCall) async {
    assert(methodCall.interface == 'org.freedesktop.NetworkManager');
    switch (methodCall.name) {
      default:
        return DBusMethodErrorResponse.unknownMethod();
    }
  }
}

class _FakeXdgTimedateObject extends DBusObject {
  _FakeXdgTimedateObject(this.server)
      : super(DBusObjectPath('/org/freedesktop/timedate1'));

  final FakeDBusServer server;

  @override
  Future<DBusMethodResponse> getProperty(String interface, String name) async {
    assert(interface == 'org.freedesktop.timedate1');
    switch (name) {
      case 'Timezone':
        return DBusGetPropertyResponse(DBusString(server.timezone));
      default:
        return DBusMethodErrorResponse.unknownProperty();
    }
  }

  @override
  Future<DBusMethodResponse> handleMethodCall(DBusMethodCall methodCall) async {
    assert(methodCall.interface == 'org.freedesktop.timedate1');
    switch (methodCall.name) {
      case 'SetTimezone':
        server.timezone = methodCall.values[0].asString();
        await emitPropertiesChanged(
          'org.freedesktop.timedate1',
          changedProperties: {'Timezone': DBusString(server.timezone)},
        );
        return DBusMethodSuccessResponse();
      default:
        return DBusMethodErrorResponse.unknownMethod();
    }
  }
}

class _FakeGdmSessionObject extends DBusObject {
  _FakeGdmSessionObject(this.server)
      : super(DBusObjectPath('/org/gnome/DisplayManager/Session'));

  final FakeDBusServer server;

  @override
  Future<DBusMethodResponse> handleMethodCall(DBusMethodCall methodCall) async {
    switch (methodCall.name) {
      case 'AnswerQuery':
        assert(methodCall.interface == 'org.gnome.DisplayManager.UserVerifier');
        await emitSignal(
          'org.gnome.DisplayManager.Greeter',
          'SessionOpened',
          const [DBusString('gdm-password')],
        );
        return DBusMethodSuccessResponse();
      case 'BeginVerificationForUser':
        assert(methodCall.interface == 'org.gnome.DisplayManager.UserVerifier');
        await emitSignal(
          'org.gnome.DisplayManager.UserVerifier',
          'SecretInfoQuery',
          const [DBusString('gdm-password')],
        );
        return DBusMethodSuccessResponse();
      case 'StartSessionWhenReady':
        assert(methodCall.interface == 'org.gnome.DisplayManager.Greeter');
        return DBusMethodSuccessResponse();
      default:
        return DBusMethodErrorResponse.unknownMethod();
    }
  }
}

class _FakeProductService implements ProductService {
  @override
  ProductInfo getProductInfo() =>
      const ProductInfo(name: 'Ubuntu', version: '23.10');

  @override
  String getReleaseNotesURL(String languageCode) =>
      'https://wiki.ubuntu.com/ManticMinotaur/ReleaseNotes';
}

class _FakeUrlLauncher implements UrlLauncher {
  @override
  Future<bool> canLaunchUrl(String url) async => true;

  @override
  Future<bool> launchUrl(String url) async => true;
}

class _FakeProvdLocaleClient implements provd.ProvdLocaleClient {
  _FakeProvdLocaleClient();

  String _locale = 'en_US.UTF-8';
  @override
  Future<String> getLocale() async => _locale;

  @override
  Future<void> setLocale(String locale) async => _locale = locale;
}

class FakeProvdUserClient implements provd.ProvdUserClient {
  @override
  Future<void> createUser(provd.User user) async {}

  @override
  Future<provd.UsernameValidation> validateUsername(String username) async =>
      provd.UsernameValidation.OK;
}

class _FakeProvdKeyboardClient implements provd.ProvdKeyboardClient {
  @override
  Future<void> setInputSource(String layout, String variant) async {}

  @override
  Future<void> setKeyboard(String layout, String variant) async {}

  @override
  Future<provd.KeyboardSetup> getKeyboard() async => provd.KeyboardSetup(
        settings: provd.KeyboardSettings(
          layout: 'gb',
          variant: '',
        ),
        layouts: [
          provd.KeyboardLayout(
            code: 'gb',
            name: 'Englisch (Britisch)',
            variants: [
              provd.KeyboardVariant(
                code: '',
                name: 'English (Britisch)',
              ),
            ],
          ),
        ],
      );
}

class _FakeProvdTelemetryClient implements provd.ProvdTelemetryClient {
  @override
  Future<String> collect() async => '';

  @override
  Future<provd.SendResponseType> collectAndSend() async =>
      provd.SendResponseType.SUCCESS;

  @override
  Future<provd.SendResponseType> sendDecline() async =>
      provd.SendResponseType.SUCCESS;
}

class _FakeProvdTimezoneClient implements provd.ProvdTimezoneClient {
  String _timezone = 'Etc/UTC';
  @override
  Future<String> getTimezone() async => _timezone;

  @override
  Future<void> setTimezone(String timezone) async => _timezone = timezone;
}

class FakePrivacyService implements PrivacyService {
  @override
  Future<bool> isLocationEnabled() async => false;

  @override
  Future<void> setLocationEnabled(bool value) async {}
}

class _FakeProvdAccessibilityClient implements provd.ProvdAccessibilityClient {
  @override
  Future<bool> getHighContrast() async => false;

  @override
  Future<void> enableHighContrast() async {}

  @override
  Future<void> disableHighContrast() async {}

  @override
  Future<bool> getLargeText() async => false;

  @override
  Future<void> enableLargeText() async {}

  @override
  Future<void> disableLargeText() async {}

  @override
  Future<bool> getScreenReader() async => false;

  @override
  Future<void> enableScreenReader() async {}

  @override
  Future<void> disableScreenReader() async {}

  @override
  Future<bool> getVisualAlerts() async => false;

  @override
  Future<void> enableVisualAlerts() async {}

  @override
  Future<void> disableVisualAlerts() async {}

  @override
  Future<bool> getReducedMotion() async => false;

  @override
  Future<void> enableReducedMotion() async {}

  @override
  Future<void> disableReducedMotion() async {}

  @override
  Future<bool> getScreenKeyboard() async => false;

  @override
  Future<void> enableScreenKeyboard() async {}

  @override
  Future<void> disableScreenKeyboard() async {}

  @override
  Future<bool> getStickyKeys() async => false;

  @override
  Future<void> enableStickyKeys() async {}

  @override
  Future<void> disableStickyKeys() async {}

  @override
  Future<bool> getSlowKeys() async => false;

  @override
  Future<void> enableSlowKeys() async {}

  @override
  Future<void> disableSlowKeys() async {}

  @override
  Future<bool> getMouseKeys() async => false;

  @override
  Future<void> enableMouseKeys() async {}

  @override
  Future<void> disableMouseKeys() async {}

  @override
  Future<bool> getDesktopZoom() async => false;

  @override
  Future<void> enableDesktopZoom() async {}

  @override
  Future<void> disableDesktopZoom() async {}
}

class _FakeProvdGdmClient implements provd.ProvdGdmClient {
  @override
  Future<void> launchDesktopSession(String username, String password) async {}
}

class _FakeProvdProClient implements provd.ProvdProClient {
  _FakeProvdProClient();

  @override
  Stream<provd.ProMagicAttachResponse> proMagicAttach() {
    return Stream.fromIterable(
      [
        provd.ProMagicAttachResponse(
          type: provd.ProMagicAttachResponseType.USER_CODE,
          userCode: '123456',
        ),
        provd.ProMagicAttachResponse(
          type: provd.ProMagicAttachResponseType.SUCCESS,
        ),
      ],
    );
  }

  @override
  Future<provd.ProAttachResponse> proAttach(String token) {
    return Future.value(
      provd.ProAttachResponse(
        type: provd.ProAttachResponse_ProAttachResponseType.SUCCESS,
      ),
    );
  }
}
