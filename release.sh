#!/bin/bash

set -euo pipefail

if [ "$#" -ne 0 ]; then
    echo "Usage: ./release.sh" >&2
    exit 1
fi

cd "$(dirname "$0")"

echo "Running Flutter tests..."
flutter test

echo "Running Flutter analysis..."
flutter analyze

echo "Validating the iOS Swift package manifest..."
xcrun swift package --package-path ios/card_management_sdk dump-package > /dev/null

echo "Building the Android example..."
(cd example && flutter build apk --debug)

echo "Checking the package for publication..."
flutter pub publish --dry-run

echo "Validation complete. Publish separately from the reviewed release commit."
