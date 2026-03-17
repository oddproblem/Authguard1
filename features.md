# AuthGuard Features

AuthGuard is a secure, modern TOTP Authenticator application built with Flutter. Below are its primary features:

### 1. Secure TOTP Authentication
*   Generates standard 6-digit Time-based One-Time Passwords (TOTP).
*   Uses SHA1 algorithm with 30-second intervals for maximum compatibility (e.g., Google, GitHub, AWS).
*   Dynamic countdown timer showing the remaining validity of the current code.

### 2. QR Code Integration
*   Quickly add accounts by scanning standard `otpauth://` QR codes.
*   Uses the latest `mobile_scanner` for fast and reliable scanning.

### 3. Manual Account Entry
*   Support for adding accounts manually if QR code scanning is unavailable.
*   Validates Base32 secret format before saving.

### 4. Advanced Security & Privacy
*   **Encrypted Storage**: Secrets are stored using `flutter_secure_storage`, which utilizes platform-specific secure hardware (Keystore on Android, Keychain on iOS).
*   **Biometric Lock**: Protects your codes with Fingerprint or Face IDs.
*   **App Protection**: Prevents unauthorized back-button navigation during the unlock process.

### 5. Cloud Authentication & Backend Synchrony
*   Integrated with **Supabase** for secure user login and registration.
*   Identity-verified access to the authenticator vault.

### 6. Remote Configuration (Kill Switch)
*   Fetches app status from a remote server on startup.
*   Allows administrators to broadcast messages or disable the app in case of emergency updates.

### 7. Modern User Interface
*   Sleek Dark Mode interface.
*   Smooth animations and micro-interactions powered by `flutter_animate`.
*   Clipboard integration for easy one-tap copying of OTP codes.
