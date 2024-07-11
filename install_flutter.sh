#!/bin/bash

# Download Flutter SDK
wget https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_2.10.3-stable.tar.xz
tar xf flutter_linux_2.10.3-stable.tar.xz


# Add Flutter to PATH
export PATH="$PATH:`pwd`/flutter/bin"

# Run Flutter doctor
flutter doctor

# Enable Flutter web
flutter config --enable-web