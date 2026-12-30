
#!/bin/bash
#Simple install script for Medved Say
set -e

echo "Installing medvedSay..."

# Check for source file
if [ ! -f "medvedSay.c" ]; then
    echo "Error: medvedSay.c not found!"
    exit 1
fi

# Create local bin directory
mkdir -p "$HOME/.local/bin"

# Compile
gcc medvedSay.c -o medvedSay

# Install
install -m 755 medvedSay "$HOME/.local/bin/medvedSay"

echo "medvedSay installed successfully!"

# Check PATH
if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
    echo "Add ~/.local/bin to your PATH:"
    echo 'export PATH="$HOME/.local/bin:$PATH"'
fi

echo "Run medvedSay from anywhere using:"
echo 'medvedSay "Respect ++"'
#Blyat