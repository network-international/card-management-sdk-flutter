## Unreleased

* `setPin`, `verifyPin`, and `changePin` now throw a `PlatformException` with code `INVALID_RESPONSE` when the native SDK returns neither a success result nor an error, instead of returning a `success` status.
* `getPin` now throws a `PlatformException` with code `INVALID_RESPONSE` when the native SDK returns neither a PIN nor an error, instead of returning `null`.

## 0.4.3

* Upgrade native Core to 0.2.3 so iOS framework slices include `CFBundleShortVersionString` and a privacy manifest.
* Remove the invalid networking required-reason declaration from the iOS privacy manifest.
* Document the temporary Flutter iOS archive workaround for Core binaries missing `CFBundleShortVersionString`.

## 0.4.2

* Update native Core to 0.2.2 to preserve Gson `@SerializedName` metadata in minified Android releases and keep card/PIN request and response wire field names intact.
* Mark Flutter Android releases 0.2.0 through 0.4.1 as affected; migrate directly to 0.4.2. Earlier plugin lines will not receive backports.

## 0.4.1

* Update native Core to 0.2.1 to restore the legacy Android certificate Common Name and prevent backend `1000 / Validation failed` regressions.
* Add migration guidance for 0.2.x, 0.3.x, and 0.4.x consumers.

## 0.4.0

* Update the native Core dependency to 0.2.0 and expose `uniqueReferenceCode` in platform error details.

## 0.3.0

* **Breaking:** iOS integration now requires Swift Package Manager; CocoaPods integration for this plugin is no longer supported.
* Require Flutter 3.41 or later and resolve Core 0.1.1 through Swift Package Manager.
* Migrate the iOS example to Swift Package Manager and refresh its plugin lockfile.

## 0.2.0

* Native stack uses **Core only** (`ae.network:ni-card-management-sdk-core:0.1.1` / XCFramework 0.1.1). Removed dependency on Android/iOS UI SDKs — Flutter owns UI.

## 0.1.6

* Remove obsolete data from example

## 0.1.5

* Updated dependencies, example, readme

## 0.1.5

* Updated dependencies, example, readme

## 0.1.5

* Updated dependencies, example, readme

## 0.1.5

* Updated dependencies, example, readme

## 0.1.4

* Updated NICardManagementSDK to version 2.1.7

## 0.1.3

* Fixed Android plugin integration to use the native SDK suspend APIs correctly.
* Updated Android PIN retrieval to call the native `viewPin` API.

## 0.1.2

* Fixed rootUrl example in README: corrected path from `/api/v2/sdk/v2` to `/sdk/v2`.
* Added pub.dev badge and link to README.
* Updated example app to use published package version instead of local path dependency.

## 0.1.1

* Fixed iOS deployment target documentation: corrected minimum to 15.0 (was incorrectly stated as 12.0).

## 0.1.0

* First public release of the Flutter plugin.
* Added SDK initialization support for Android and iOS.
* Added card details retrieval.
* Added PIN operations: set PIN, verify PIN, change PIN, and get PIN.
* Added integration guidance in the README, including Android ProGuard / R8 notes.

## 0.0.1

* Initial internal project scaffold.
