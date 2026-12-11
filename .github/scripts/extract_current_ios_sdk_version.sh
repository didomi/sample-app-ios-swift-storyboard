#!/bin/bash

#----------------------------------------------------------
# Extract iOS SDK version (eg: 1.2.3)
# Returns the exact version of the didomi-ios-sdk-spm package
# required by the Xcode project
#----------------------------------------------------------

project=$(ls -d *.xcodeproj | head -n1)

# Read the "version" of the requirement in the didomi-ios-sdk-spm package reference block
version=$(awk '
  /XCRemoteSwiftPackageReference "didomi-ios-sdk-spm" \*\/ = \{/ { inBlock = 1 }
  inBlock && /version = / { gsub(/[^0-9.]/, "", $3); print $3; exit }
  inBlock && /^\t\t};/ { exit }
' "$project/project.pbxproj")

if [[ ! $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "Error while getting iOS version"
  exit 1
fi

echo "$version"
