#!/bin/bash

# Navigate to the project root
cd /home/nirnay/projects/techexpreso/clothing/app

# Clean the project
fvm flutter clean

# Get dependencies
fvm flutter pub get

# Run the app
fvm flutter run
