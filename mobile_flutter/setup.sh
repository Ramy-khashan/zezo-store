#!/usr/bin/env bash
# One-time setup: generates android/ios folders and installs packages.
set -e
cd "$(dirname "$0")"
flutter create . --org com.ramykhashan --project-name zezo_store --platforms android,ios
flutter pub add dio flutter_bloc go_router flutter_secure_storage cached_network_image socket_io_client intl
flutter pub get
echo "Done. Run: flutter run --dart-define=API_URL=http://10.0.2.2:3000/api/v1"
