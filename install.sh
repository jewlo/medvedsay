
#!/usr/bin/env bash

set -euo pipefail

REPO="https://github.com/jewlo/medvedSay.git"
INSTALL_DIR="$HOME/.local/src/medvedSay"
BIN_DIR="$HOME/.local/bin"
MAN_DIR="$HOME/.local/share/man/man1"

echo "=============================="
echo "       medvedSay Installer"
echo "=============================="

# Install missing dependencies
install_dependencies() {
    local packages=()

    command -v git >/dev/null 2>&1 || packages+=(git)
    command -v gcc >/dev/null 2>&1 || packages+=(gcc)
    command -v man >/dev/null 2>&1 || packages+=(man-db)

    if [ ${#packages[@]} -eq 0 ]; then
        echo "[+] Dependencies are installed."
        return
    fi

    echo "[+] Installing dependencies: ${packages[*]}"

    if ! command -v sudo >/dev/null 2>&1; then
        echo "Error: sudo is required to install dependencies."
        exit 1
    fi

    if command -v pacman >/dev/null 2>&1; then
        sudo pacman -S --needed "${packages[@]}"

    elif command -v apt-get >/dev/null 2>&1; then
        sudo apt-get update
        sudo apt-get install -y "${packages[@]}"

    elif command -v dnf >/dev/null 2>&1; then
        sudo dnf install -y "${packages[@]}"

    elif command -v zypper >/dev/null 2>&1; then
        sudo zypper install -y "${packages[@]}"

    elif command -v apk >/dev/null 2>&1; then
        sudo apk add "${packages[@]}"

    else
        echo "Error: Unsupported package manager."
        exit 1
    fi
}

install_dependencies

# Get source code
if [ -f "./medvedSay.c" ]; then
    SOURCE_DIR="$(pwd)"
else
    echo "[+] Cloning repository..."

    mkdir -p "$(dirname "$INSTALL_DIR")"

    if [ -d "$INSTALL_DIR/.git" ]; then
        git -C "$INSTALL_DIR" pull --ff-only
    else
        git clone "$REPO" "$INSTALL_DIR"
    fi

    SOURCE_DIR="$INSTALL_DIR"
fi

# Check source file
if [ ! -f "$SOURCE_DIR/medvedSay.c" ]; then
    echo "Error: medvedSay.c not found!"
    exit 1
fi

# Compile
echo "[+] Compiling medvedSay..."

mkdir -p "$BIN_DIR"

gcc -Wall -Wextra -O2 \
    "$SOURCE_DIR/medvedSay.c" \
    -o "$BIN_DIR/medvedSay"

# Install man page
if [ -f "$SOURCE_DIR/medvedSay.1" ]; then
    echo "[+] Installing man page..."

    mkdir -p "$MAN_DIR"

    install -m 644 \
        "$SOURCE_DIR/medvedSay.1" \
        "$MAN_DIR/medvedSay.1"
fi

# Configure PATH and MANPATH
echo "[+] Configuring shell..."

add_line() {
    local file="$1"
    local line="$2"

    touch "$file"

    if ! grep -Fqx "$line" "$file"; then
        echo "$line" >> "$file"
    fi
}

if [[ "$SHELL" == */fish ]]; then
    add_line "$HOME/.config/fish/config.fish" \
        'fish_add_path "$HOME/.local/bin"'

    add_line "$HOME/.config/fish/config.fish" \
        'set -gx MANPATH "$HOME/.local/share/man" $MANPATH'

elif [[ "$SHELL" == */zsh ]]; then
    add_line "$HOME/.zshrc" \
        'export PATH="$HOME/.local/bin:$PATH"'

    add_line "$HOME/.zshrc" \
        'export MANPATH="$HOME/.local/share/man:$MANPATH"'

else
    add_line "$HOME/.bashrc" \
        'export PATH="$HOME/.local/bin:$PATH"'

    add_line "$HOME/.bashrc" \
        'export MANPATH="$HOME/.local/share/man:$MANPATH"'
fi

echo ""
echo "=============================="
echo "   Installation successful!"
echo "=============================="
echo ""
echo "Run: medvedSay respect moment"
echo "Man: man medvedSay"
echo ""
echo "Restart your terminal to apply PATH changes."
