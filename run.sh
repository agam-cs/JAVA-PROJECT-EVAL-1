#!/usr/bin/env bash
# Compile and run the Student Club Activity Organizer (Linux / macOS / Git Bash). Needs a JDK 17+.
set -e
cd "$(dirname "$0")"
OUT=target/classes
mkdir -p "$OUT"
echo "Compiling project sources..."
javac --release 17 -encoding UTF-8 -d "$OUT" $(find src/main/java -name '*.java')
cp -r src/main/resources/. "$OUT"/
echo "Starting Student Club Activity Organizer..."
exec java -cp "$OUT" com.cluborganizer.app.Main
