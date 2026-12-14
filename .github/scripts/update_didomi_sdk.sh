#!/bin/bash

#----------------------------------------------------------
# Update iOS SDK version (latest tag of the Swift package)
#----------------------------------------------------------

lastVersion=$(sh .github/scripts/query_last_ios_sdk_version.sh)
if [[ -z $lastVersion ]]; then
  echo "Error while getting ios SDK version"
  exit 1
fi

echo "iOS SDK last version is $lastVersion"

project=$(ls -d *.xcodeproj | head -n1)

# Update the exact version required in the didomi-ios-sdk-spm package reference block
awk -v version="$lastVersion" '
  /XCRemoteSwiftPackageReference "didomi-ios-sdk-spm" \*\/ = \{/ { inBlock = 1 }
  inBlock && /version = / { sub(/version = [^;]*;/, "version = " version ";"); inBlock = 0 }
  inBlock && /^\t\t};/ { inBlock = 0 }
  { print }
' "$project/project.pbxproj" > "$project/project.pbxproj.tmp" || exit 1
mv "$project/project.pbxproj.tmp" "$project/project.pbxproj"

# Update Package.resolved
xcodebuild -resolvePackageDependencies -project "$project" || exit 1
