#!/bin/bash

#----------------------------------------------------------
# Build the sample app for the simulator, to check that it
# still compiles with the updated iOS SDK
#----------------------------------------------------------

project=$(ls -d *.xcodeproj | head -n1)
scheme="${project%.xcodeproj}"

xcodebuild build \
  -project "$project" \
  -scheme "$scheme" \
  -destination "generic/platform=iOS Simulator" \
  CODE_SIGNING_ALLOWED=NO || exit 1
