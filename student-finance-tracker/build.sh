#!/bin/bash
# Paisa Tracker - build script by TheOwl
set -e
cd "$(dirname "$0")"
[ -z "$JAVA_HOME" ] && echo "Set JAVA_HOME to JDK 17" && exit 1
[ -z "$ANDROID_HOME" ] && echo "Set ANDROID_HOME" && exit 1
export PATH=$JAVA_HOME/bin:$PATH

if [ ! -d node_modules ]; then npm install; fi
if [ ! -d platforms/android ]; then npx cordova platform add android; fi
if [ ! -d plugins/cordova-plugin-privacyscreen ] && [ -d ../local-plugins/cordova-plugin-privacyscreen ]; then
  npx cordova plugin add ../local-plugins/cordova-plugin-privacyscreen
fi
echo "sdk.dir=$ANDROID_HOME" > platforms/android/local.properties
npx cordova build android --debug
cp platforms/android/app/build/outputs/apk/debug/app-debug.apk ../PaisaTracker.apk
echo "✅ Built: ../PaisaTracker.apk"
ls -lh ../PaisaTracker.apk
