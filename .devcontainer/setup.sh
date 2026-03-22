#!/usr/bin/env bash
set -euo pipefail

# Install pnpm
npm install -g pnpm

# Install Flutter SDK
FLUTTER_VERSION="3.29.2"
FLUTTER_DIR="$HOME/flutter"
if [ ! -d "$FLUTTER_DIR" ]; then
  curl -fsSL "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${FLUTTER_VERSION}-stable.tar.xz" \
    | tar -xJ -C "$HOME"
fi
echo "export PATH=\"\$PATH:$FLUTTER_DIR/bin\"" >> "$HOME/.bashrc"
echo "export PATH=\"\$PATH:$FLUTTER_DIR/bin\"" >> "$HOME/.zshrc" 2>/dev/null || true
export PATH="$PATH:$FLUTTER_DIR/bin"

# Disable Flutter analytics in CI/codespaces
flutter config --no-analytics 2>/dev/null || true

# Install Node dependencies
pnpm install

# Set up .env for API
if [ ! -f packages/api/.env ]; then
  cp packages/api/.env.example packages/api/.env
  # Point to the codespaces PostgreSQL instance
  sed -i 's|postgresql://postgres:password@localhost:5432/cyclelegend|postgresql://postgres:postgres@localhost:5432/cyclelegend|g' packages/api/.env
fi

# Create database and push schema
createdb -U postgres cyclelegend 2>/dev/null || true
pnpm --filter @cyclelegend/api db:push

# Install Flutter dependencies
cd packages/app && "$FLUTTER_DIR/bin/flutter" pub get || true

echo "✓ CycleLegend dev environment ready"
echo "  API:     pnpm dev  (http://localhost:3000)"
echo "  Flutter: cd packages/app && flutter run -d web-server --web-port 8080"
