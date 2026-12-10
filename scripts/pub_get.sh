#!/bin/bash
set -e

for dir in */; do
  if [ -f "${dir}pubspec.yaml" ]; then
    echo "Running flutter pub get in ${dir}..."
    (cd "$dir" && flutter pub get)
  fi
done
