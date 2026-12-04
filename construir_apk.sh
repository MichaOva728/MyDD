#!/usr/bin/env sh
set -e
cd "$(dirname "$0")"
[ -f ../MyDD/index.html ] && python3 sincronizar_index.py
if [ -x ./gradlew ]; then ./gradlew assembleRelease; else gradle assembleRelease; fi
cp app/build/outputs/apk/release/app-release.apk MyDD.apk
echo "Listo: $(pwd)/MyDD.apk"
