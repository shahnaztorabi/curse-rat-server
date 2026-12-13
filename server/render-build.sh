#!/bin/bash
set -e

echo "--- Installing Android SDK and Java ---"
apt-get update
apt-get install -y openjdk-11-jdk unzip wget zip

# دانلود و نصب Android command line tools
mkdir -p /opt/android-sdk/cmdline-tools
cd /opt/android-sdk/cmdline-tools
wget -q https://dl.google.com/android/repository/commandlinetools-linux-10406996_latest.zip -O cmdline-tools.zip
unzip -q cmdline-tools.zip
mv cmdline-tools latest
cd /
export ANDROID_HOME=/opt/android-sdk
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools

# نصب پلتفرم و بیلد تولز مورد نیاز پروژه
yes | sdkmanager --licenses || true
sdkmanager "platforms;android-29" "build-tools;29.0.3"

echo "--- Compiling Client to base.apk ---"
cd client
chmod +x gradlew
./gradlew assembleRelease

echo "--- Copying base.apk to server ---"
cd ..
cp client/app/build/outputs/apk/release/app-release-unsigned.apk server/base.apk

echo "--- Installing Server NPM ---"
cd server
npm install
