#!/bin/bash

# Navigate to the project root
cd /home/nirnay/projects/techexpreso/clothing/app

# Run the build_runner to generate Hive adapters
flutter pub run build_runner build --delete-conflicting-outputs
