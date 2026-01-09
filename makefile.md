Makefile targets yang tersedia

Development
make install - Install semua dependencies (package, example, widgetbook)
make setup - Setup lengkap (install + format + analyze)
make format - Format semua kode Dart
make lint / make analyze - Run linter/analyzer
make test - Run semua tests
make check - Run semua checks (format-check + lint + test)

Running Apps
make example - Run example app
make example-web - Run example app di web (Chrome)
make widgetbook - Run widgetbook di Chrome
make widgetbook-device - Run widgetbook di device apapun

Build & Publish
make build - Build package
make clean - Clean build artifacts
make publish-dry-run - Validate sebelum publish (dry-run)
make publish - Publish ke pub.dev (dengan konfirmasi)

Utilities
make help - Tampilkan semua commands
make version - Tampilkan versi package
make changelog - Tampilkan changelog
make outdated - Check outdated dependencies
make upgrade - Upgrade semua dependencies
make doctor - Run Flutter doctor
make devices - List available devices

Comprehensive
make all - Run format, lint, test, dan build (comprehensive check)
make ci - Run CI checks (untuk CI/CD pipeline)
make pre-commit - Run checks sebelum commit