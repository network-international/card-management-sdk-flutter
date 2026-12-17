# Network International Card Management SDK Flutter Plugin

[![pub.dev](https://img.shields.io/pub/v/card_management_sdk.svg)](https://pub.dev/packages/card_management_sdk)

The Network International Card Management SDK Flutter Plugin allows you to integrate with Network International standard APIs for card management. (https://developer.network.ae).

## Features

- **SDK Initialization**: Initialize the SDK session with authentication and configuration
- **Card Details**: Fetch comprehensive card information (PAN, expiry, cardholder details, etc.)
- **PIN Management**: Set, verify, change, and retrieve card PINs securely
- **Flexible Configuration**: Support for custom network headers and debug logging
- **Multi-Platform**: Native implementations for both Android and iOS
- **Type-Safe**: Full Dart typing with proper error handling

## Supported Platforms

- **Android** API level 24+
- **iOS** 15.0+
- **Flutter** 3.41.0 or higher for `0.3.x+`; legacy `0.2.x` supports Flutter 3.3.0+
- **Dart** 3.11.1 or higher

## Installation

The package is available on [pub.dev](https://pub.dev/packages/card_management_sdk).

Add the dependency in your `pubspec.yaml`:

```yaml
dependencies:
  card_management_sdk: ^0.4.1
```

This plugin uses **Core** `0.2.0` on Android/iOS (not the native UI SDKs). Native façade docs: [Core README](https://github.com/network-international/card-management-sdk-core).

Then install packages:

```bash
flutter pub get
```

## Migration guide

### Choose the patch line for your current environment

The Android certificate-subject compatibility fix is released as a patch on each maintained line:

| Current Flutter plugin line | Fixed version | Tooling/iOS packaging retained |
| --- | --- | --- |
| `0.2.x` | `0.2.1` | Flutter `>=3.3.0`; CocoaPods delivery for the plugin |
| `0.3.x` | `0.3.1` | Flutter `>=3.41.0`; Swift Package Manager |
| `0.4.x` | `0.4.1` | Latest constraints; Swift Package Manager |

This allows an application to receive the Core fix without first upgrading Flutter/Dart or changing its iOS packaging model. `0.1.6` is not affected by the Android certificate-subject regression.

### `0.1.6` to `0.2.x`

This is primarily a native dependency migration; the Dart `initialize` and card/PIN methods remain the same.

- Android moves from the JitPack native UI SDK to public Core `0.1.x`.
- iOS moves from the CocoaPods `NICardManagementSDK` dependency to the Core XCFramework downloaded by the plugin.
- Flutter owns the presentation layer; remove direct native UI SDK dependencies only if the application does not use them elsewhere.
- Re-run dependency installation:

```bash
flutter clean
flutter pub get
```

If Android is the only target, use `0.2.1` to avoid the Core certificate-subject regression while retaining the older Flutter compatibility line.

### `0.2.x` to `0.3.x`

This is the breaking iOS packaging transition:

1. Use Flutter `>=3.41.0`.
2. Enable Swift Package Manager for the Flutter project:

```bash
flutter config --enable-swift-package-manager
```

3. Regenerate the iOS dependency graph and verify the project:

```bash
flutter clean
flutter pub get
cd example
flutter build ios --debug --simulator --no-codesign
```

Run equivalent commands in your host application directory. Do not remove CocoaPods globally if other Flutter plugins or host application dependencies still require it; this plugin no longer provides a podspec and resolves Core through SwiftPM.

### `0.3.x` to `0.4.x`

There is no known Dart API-breaking change:

- Core moves from `0.1.x` to `0.2.x`;
- native error handling exposes `uniqueReferenceCode` in `PlatformException.details` when the backend provides it;
- iOS remains SwiftPM-based.

```dart
try {
  await sdk.getCardDetails();
} on PlatformException catch (e) {
  final referenceCode = (e.details as Map?)?['uniqueReferenceCode'];
  // Correlate backend/support logs using referenceCode.
}
```

For the Android certificate compatibility fix, use `0.4.1` rather than `0.4.0`.

### Release validation

Run `./release.sh` from a clean, reviewed release commit to test, analyze, build the Android example, and run the pub.dev publish dry run. Validate the iOS example separately. The script does not commit, tag, push, or publish.

## SDK Configuration

Create an SDK instance once (for example in your service layer or app startup)
and call `initialize` before any other operation.

```dart
import 'package:card_management_sdk/card_management_sdk.dart';

final sdk = CardManagementSdk();

Future<void> configureSdk() async {
	await sdk.initialize(
		token: '<access_token>',
		rootUrl: 'https://<your-api-host>/sdk/v2',
		bankCode: '<bank_code>',
		cardIdentifierId: '<card_identifier_id>',
		cardIdentifierType: '<card_identifier_type>',
		debugLogToConsole: false,
		extraNetworkHeaders: {
			'x-custom-header': 'value',
		},
	);
}
```

### `initialize` Parameters

- `token`: Authorization token used by SDK API calls - shold be generated on your Middleware the same way as for standard API calls.
- `rootUrl`: Base URL for your SDK backend endpoint, example `https://api-uat.network.global/sdk/v2` - SDK will use it as a base URL path for creating necessary requests, final requests will be created by concatenating path components to the rootUrl. #Note: rootUrl can be used to route all SDK requests through your Middleware (in this case it will be used as a proxy) to NI services - for the full controll of SDK requests flow.
- `bankCode`: FI code.
- `cardIdentifierId`: Card identifier value.
- `cardIdentifierType`: Type for the identifier (for example, `EXID`).
- `debugLogToConsole`: Optional; enables SDK debug logs in console.
- `extraNetworkHeaders`: Optional; extra headers to attach to network calls.

## API usage (no Flutter UI widgets)

Dart methods below are this plugin’s API. Underlying native ops are Core — see [Core README](https://github.com/network-international/card-management-sdk-core).


Check `example` directory for impmemenattion details.

Always call `initialize` successfully before invoking these methods.

### Fetch Card Details

```dart
Future<Map<String, dynamic>?> fetchCardDetails() async {
	try {
		final details = await sdk.getCardDetails();
		return details;
	} catch (e) {
		// Handle SDK/platform errors in your app flow.
		rethrow;
	}
}
```

### Set PIN

```dart
Future<Map<String, dynamic>?> setPin(String pin) async {
	try {
		final result = await sdk.setPin(pin);
		return result;
	} catch (e) {
		rethrow;
	}
}
```

### Verify PIN

```dart
Future<Map<String, dynamic>?> verifyPin(String pin) async {
	try {
		final result = await sdk.verifyPin(pin);
		return result;
	} catch (e) {
		rethrow;
	}
}
```

### Change PIN

```dart
Future<Map<String, dynamic>?> changePin(String oldPin, String newPin) async {
	try {
		final result = await sdk.changePin(oldPin, newPin);
		return result;
	} catch (e) {
		rethrow;
	}
}
```

### Get PIN

```dart
Future<String?> getPin() async {
	try {
		final pin = await sdk.getPin();
		return pin;
	} catch (e) {
		// Handle SDK/platform errors in your app flow.
		rethrow;
	}
}
```

## Error Handling

All methods throw exceptions that should be caught and handled appropriately in your application:

```dart
try {
	await sdk.initialize(...);
} on PlatformException catch (e) {
	print('Platform error: ${e.code} - ${e.message}');
	// When the backend returns it, server correlation is exposed as:
	// final referenceCode = (e.details as Map?)?['uniqueReferenceCode'];
	// Handle platform-specific errors
} catch (e) {
	print('Unexpected error: $e');
	// Handle other errors
}
```

## Public API

```dart
class CardManagementSdk {
	Future<void> initialize({...});
	Future<Map<String, dynamic>?> getCardDetails();
	Future<Map<String, dynamic>?> setPin(String pin);
	Future<Map<String, dynamic>?> verifyPin(String pin);
	Future<Map<String, dynamic>?> changePin(String oldPin, String newPin);
	Future<String?> getPin();
}
```

## Android Integration: ProGuard / R8

If your Android app enables minification (`minifyEnabled true`) for release builds,
add ProGuard/R8 rules to avoid stripping required SDK classes.

In your host app module (`android/app/proguard-rules.pro`), add:

```pro
-dontwarn javax.naming.**

-keep class org.bouncycastle.** { *; }

# Keep classes from the underlying Android Card Management SDK.
-keep class ae.network.nicardmanagementsdk.** { *; }
-keepclassmembers class ae.network.nicardmanagementsdk.** { *; }
```

And confirm your app `build.gradle(.kts)` release build type points to this file,
for example:

```kotlin
buildTypes {
	release {
		isMinifyEnabled = true
		proguardFiles(
			getDefaultProguardFile("proguard-android-optimize.txt"),
			"proguard-rules.pro"
		)
	}
}
```

If minification is disabled, these rules are not required.

## iOS Integration

### Platform Requirements

- **iOS Deployment Target**: 15.0 or higher
- **Xcode**: 15 or later
- **Swift Package Manager**: Required for this plugin's iOS integration. CocoaPods integration of this plugin is not supported.

### Configuration

Enable Swift Package Manager in your Flutter application. Flutter 3.44 and later enables it by default; on earlier supported versions, run:

```bash
flutter config --enable-swift-package-manager
```

The plugin is automatically registered and Swift Package Manager resolves Core 0.2.0. Other plugins may still require CocoaPods.

### Privacy Manifest

This plugin includes a privacy manifest (`PrivacyInfo.xcprivacy`) to comply with Apple's Privacy Manifest requirements. No additional action is needed unless your app has custom privacy requirements.

## Troubleshooting

### Initialization Failures

**Problem**: `initialize()` throws an error  
**Solution**:
- Verify your token is valid and not expired
- Check that `rootUrl` points to the correct API endpoint for your environment
- Ensure `bankCode`, `cardIdentifierId`, and `cardIdentifierType` are correctly provided
- Confirm network connectivity to the backend

### Android: Method Not Found Errors

**Problem**: `MissingMethodException` on Android  
**Solution**:
- Verify ProGuard/R8 rules are correctly configured if minification is enabled
- Clean and rebuild: `flutter clean && flutter pub get && flutter run`
- Check that `ae.network.nicardmanagementsdk` package is properly resolved

### iOS: Package Resolution Issues

**Problem**: The plugin or Core package fails to resolve
**Solution**:
- Check that Swift Package Manager is enabled and Xcode is 15 or later.
- Run `flutter pub get` and check connectivity to the Core GitHub repository and release.
- Verify the app's iOS deployment target is 15.0 or later.

### Network Errors

**Problem**: `SocketException` or connection timeouts  
**Solution**:
- Verify app has internet connectivity
- Check that `rootUrl` is accessible in your network environment
- Confirm no firewall/proxy is blocking SDK API calls
- Try with `debugLogToConsole: true` to see detailed logs

## Notes

- Do not hardcode production tokens or sensitive card data in source code.
- Ensure no sensitive data (PIN, clear PAN, etc.) is logged anywhere between app UI layer and the SDK
- Always initialize the SDK before calling other methods
- The SDK is designed for single-session use; create a new instance if you need to switch authentication contexts

## Contributing

We welcome contributions to improve this plugin. To contribute:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

Please ensure:
- Code follows Dart/Flutter best practices
- All tests pass: `flutter test`
- Code is formatted: `dart format .`
- No linting issues: `flutter analyze`

## Support

For support and questions:

- **Documentation**: See [Network International Developer Portal](https://developer.network.ae)
- **Issues**: Report issues on [GitHub Issues](https://github.com/network-international/card-management-sdk-flutter/issues)
- **Email**: Contact Network International support team

## License

This plugin is licensed under the MIT License. See [LICENSE](LICENSE) file for details.

## Copyright

Copyright (c) 2026–present Network International


