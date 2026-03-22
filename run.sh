#!/bin/bash

# Clean the project
echo "Cleaning project..."
flutter clean

# Get dependencies
echo "Getting dependencies..."
flutter pub get

# Run the app
echo "Running app..."
flutter run
