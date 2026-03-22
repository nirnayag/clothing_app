# Authentication Flow Test Plan

## Overview
This test plan outlines the steps to verify the authentication flow in the TechExpreso app, ensuring proper navigation and API integration.

## Test Cases

### 1. Login Flow - Existing User
1. Launch the app
2. Enter a valid phone number on the login screen
3. Click "Send OTP"
4. Verify OTP is sent successfully
5. Enter the received OTP
6. Click "Verify"
7. Verify user is navigated to the Home screen
8. Verify welcome back message is displayed

**Expected Result:** User should be logged in and navigated to the Home screen.

### 2. Login Flow - New User
1. Launch the app
2. Enter a new phone number on the login screen
3. Click "Send OTP"
4. Verify OTP is sent successfully
5. Enter the received OTP
6. Click "Verify"
7. Verify user is navigated to the Register screen
8. Complete the registration form
9. Click "Register"
10. Verify user is navigated to the Home screen

**Expected Result:** User should be registered and navigated to the Home screen.

### 3. Direct Registration Flow
1. Launch the app
2. Click "Register" link on the login screen
3. Complete the registration form
4. Click "Register"
5. Verify user is navigated to the Home screen

**Expected Result:** User should be registered and navigated to the Home screen.

### 4. Error Handling - Invalid OTP
1. Launch the app
2. Enter a valid phone number on the login screen
3. Click "Send OTP"
4. Enter an incorrect OTP
5. Click "Verify"
6. Verify error message is displayed

**Expected Result:** Error message should be displayed, and user should remain on the OTP verification screen.

### 5. Error Handling - Invalid Registration
1. Launch the app
2. Click "Register" link on the login screen
3. Submit the form with invalid data (e.g., invalid email format)
4. Verify validation error messages are displayed

**Expected Result:** Validation error messages should be displayed, and user should remain on the registration screen.

## API Response Handling

### 1. OTP Verification Response
Test the app's ability to handle different OTP verification response formats:
- Standard response with token and user data
- Response indicating new user
- Response with different field names

### 2. Registration Response
Test the app's ability to handle different registration response formats:
- Response with nested data object
- Response with direct user and token fields
- Response with different field names

## Navigation Flow

### 1. OTP Verification to Registration
Verify that when a new user completes OTP verification, they are correctly navigated to the registration screen.

### 2. OTP Verification to Home
Verify that when an existing user completes OTP verification, they are correctly navigated to the home screen.

### 3. Registration to Home
Verify that when a user completes registration, they are correctly navigated to the home screen.

## Model Integration

### 1. User Model
Verify that the User model correctly parses API responses and stores user data.

### 2. Auth Response Model
Verify that the AuthResponse model correctly handles different API response formats.

## Persistence

### 1. Token Storage
Verify that the authentication token is correctly stored and retrieved from secure storage.

### 2. User Data Storage
Verify that user data is correctly stored and retrieved from local storage.

## Conclusion
This test plan covers the key aspects of the authentication flow in the TechExpreso app. By following these test cases, we can ensure that the app correctly handles user authentication, API responses, and navigation.
