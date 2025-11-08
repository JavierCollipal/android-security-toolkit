#!/bin/bash
# Android SDK Installation Script for Security Toolkit
# This script helps install Android SDK without requiring sudo

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}═══════════════════════════════════════════════════${NC}"
echo -e "${BLUE}    Android SDK Installation for Security Toolkit    ${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════${NC}"
echo ""

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Check prerequisites
echo -e "${YELLOW}[*] Checking prerequisites...${NC}"

# Check Java
if command_exists java; then
    JAVA_VERSION=$(java -version 2>&1 | head -n 1)
    echo -e "${GREEN}[✓] Java found: $JAVA_VERSION${NC}"
else
    echo -e "${RED}[!] Java not found${NC}"
    echo "Please install Java JDK 17 or higher:"
    echo "  Ubuntu/Debian: sudo apt-get install openjdk-17-jdk"
    echo "  Or download from: https://adoptium.net/"
    exit 1
fi

# Check Python
if command_exists python3; then
    echo -e "${GREEN}[✓] Python3 found${NC}"
else
    echo -e "${YELLOW}[!] Python3 not found (optional for Frida)${NC}"
fi

# Set installation directory
DEFAULT_SDK_PATH="$HOME/Android/Sdk"
read -p "Enter Android SDK installation path [$DEFAULT_SDK_PATH]: " SDK_PATH
SDK_PATH="${SDK_PATH:-$DEFAULT_SDK_PATH}"

# Create directory
echo -e "${YELLOW}[*] Creating SDK directory...${NC}"
mkdir -p "$SDK_PATH"

# Download command line tools
echo -e "${YELLOW}[*] Downloading Android command-line tools...${NC}"
cd "$SDK_PATH"

# Get the latest command line tools
CMDLINE_TOOLS_URL="https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip"
if [ ! -f "commandlinetools.zip" ]; then
    wget -O commandlinetools.zip "$CMDLINE_TOOLS_URL" || {
        echo -e "${RED}[!] Failed to download command-line tools${NC}"
        echo "Please download manually from: https://developer.android.com/studio#command-tools"
        exit 1
    }
fi

# Extract tools
echo -e "${YELLOW}[*] Extracting tools...${NC}"
unzip -q commandlinetools.zip
mkdir -p cmdline-tools/latest
mv cmdline-tools/* cmdline-tools/latest/ 2>/dev/null || true
rm commandlinetools.zip

# Set up environment variables
echo -e "${YELLOW}[*] Setting up environment variables...${NC}"

# Add to bashrc if not already present
if ! grep -q "ANDROID_HOME=" "$HOME/.bashrc"; then
    {
        echo ""
        echo "# Android SDK Environment Variables"
        echo "export ANDROID_HOME=$SDK_PATH"
        echo "export ANDROID_SDK_ROOT=$SDK_PATH"
        echo "export PATH=\$PATH:\$ANDROID_HOME/cmdline-tools/latest/bin"
        echo "export PATH=\$PATH:\$ANDROID_HOME/platform-tools"
        echo "export PATH=\$PATH:\$ANDROID_HOME/emulator"
    } >> "$HOME/.bashrc"
    echo -e "${GREEN}[✓] Environment variables added to ~/.bashrc${NC}"
else
    echo -e "${GREEN}[✓] Environment variables already configured${NC}"
fi

# Export for current session
export ANDROID_HOME="$SDK_PATH"
export ANDROID_SDK_ROOT="$SDK_PATH"
export PATH="$PATH:$ANDROID_HOME/cmdline-tools/latest/bin"
export PATH="$PATH:$ANDROID_HOME/platform-tools"
export PATH="$PATH:$ANDROID_HOME/emulator"

# Accept licenses
echo -e "${YELLOW}[*] Accepting Android SDK licenses...${NC}"
yes | "$SDK_PATH/cmdline-tools/latest/bin/sdkmanager" --licenses >/dev/null 2>&1 || true

# Install essential packages
echo -e "${YELLOW}[*] Installing essential SDK packages...${NC}"
"$SDK_PATH/cmdline-tools/latest/bin/sdkmanager" \
    "platform-tools" \
    "emulator" \
    "build-tools;34.0.0" \
    "platforms;android-34"

# Optional: Install system image for emulator
echo ""
read -p "Do you want to install Android emulator system image? (y/N): " INSTALL_EMULATOR

if [[ "$INSTALL_EMULATOR" =~ ^[Yy]$ ]]; then
    echo -e "${YELLOW}[*] Installing Android 34 system image (this is large ~1GB)...${NC}"
    "$SDK_PATH/cmdline-tools/latest/bin/sdkmanager" \
        "system-images;android-34;google_apis;x86_64"

    # Create AVD
    echo -e "${YELLOW}[*] Creating Android Virtual Device...${NC}"
    echo "no" | "$SDK_PATH/cmdline-tools/latest/bin/avdmanager" \
        create avd -n "security_device" \
        -k "system-images;android-34;google_apis;x86_64" \
        --device "pixel_5"

    echo -e "${GREEN}[✓] AVD 'security_device' created${NC}"
fi

# Verification
echo ""
echo -e "${BLUE}═══════════════════════════════════════════════════${NC}"
echo -e "${GREEN}[✓] Android SDK Installation Complete!${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════${NC}"
echo ""
echo "Installation path: $SDK_PATH"
echo ""
echo "To use the SDK, run:"
echo -e "${YELLOW}  source ~/.bashrc${NC}"
echo ""
echo "Verify installation:"
echo -e "${YELLOW}  adb version${NC}"
echo ""

if [[ "$INSTALL_EMULATOR" =~ ^[Yy]$ ]]; then
    echo "Launch emulator with:"
    echo -e "${YELLOW}  emulator -avd security_device${NC}"
    echo ""
fi

echo "You can now use the security tools in the 'tools' directory!"
echo ""
echo -e "${GREEN}Happy security testing!${NC}"