#!/bin/bash

#----------------------------------------------------------
# Get iOS SDK last version (latest tag of the Swift package)
#----------------------------------------------------------

lastVersion=$(git ls-remote --tags --refs https://github.com/didomi/didomi-ios-sdk-spm.git \
  | sed -n 's|.*refs/tags/\([0-9]*\.[0-9]*\.[0-9]*\)$|\1|p' \
  | sort -V \
  | tail -n1)

if [[ ! $lastVersion =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "Error while getting last iOS version ($lastVersion)"
  exit 1
fi

echo "$lastVersion"
