#!/bin/bash

# Restructure existing Flutter project to Clean Architecture

echo "🚀 Restructuring project: $PWD"

# Install dependencies
flutter pub add flutter_bloc dio get_it freezed_annotation json_annotation equatable
flutter pub add --dev build_runner freezed json_serializable mockito bloc_test flutter_test

# Create folder structure
mkdir -p lib/core/{di,error,usecases}
mkdir -p lib/features/auth/{data,domain,presentation}
mkdir -p test/features/auth/{data,domain,presentation}

echo "🔨 Build runner run kar rahe hain..."
flutter pub run build_runner build --delete-conflicting-outputs

echo "✅ Restructure complete!"
