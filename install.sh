#!/usr/bin/env sh
set -eu

REPO="AchillesOrg/swish-learn"
INSTALL_DIR="${INSTALL_DIR:-$HOME/.local/bin}"
REPO_URL="https://hub.mandrusia.tech/$REPO.git"

if ! command -v swish >/dev/null 2>&1; then
  echo "swish not found; installing Swish first..."
  curl -fsSL https://hub.mandrusia.tech/AchillesOrg/Swish/raw/main/install.sh | INSTALL_DIR="$INSTALL_DIR" sh
  PATH="$INSTALL_DIR:$PATH"
fi

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Cloning $REPO..."
git clone --depth 1 "$REPO_URL" "$TMP_DIR/repo" >/dev/null 2>&1

echo "Building swish-learn..."
mkdir -p "$INSTALL_DIR"
rm -f "$INSTALL_DIR/swish-learn"
swish build "$TMP_DIR/repo/swish-learn.swish" "$INSTALL_DIR/swish-learn" >/dev/null
chmod +x "$INSTALL_DIR/swish-learn"

echo "Installed swish-learn to $INSTALL_DIR/swish-learn"
echo "Run: swish-learn"
case ":${PATH}:" in
  *":$INSTALL_DIR:"*) ;;
  *)
    echo ""
    echo "Add $INSTALL_DIR to your PATH:"
    echo "  export PATH=\"$INSTALL_DIR:\$PATH\""
    ;;
esac
