# AuthGuard

AuthGuard is a professional-grade Time-Based One-Time Password (TOTP) authenticator designed for individuals who prioritize security, privacy, and simplicity. Built with Flutter and integrated with Supabase, it provides a seamless and secure experience for managing your two-factor authentication (2FA) codes across platforms.

![Landing Page](imgs/landing%20page.jpeg)
<p align="center"><img src="docs/images/pipeline-animation.gif" alt="Animated walkthrough of the pipeline" width="900"></p>

*How AuthGuard adds an account, unlocks the vault, generates a TOTP code, and is controlled remotely. Interactive version with a timeline: [`docs/pipeline-animation.html`](docs/pipeline-animation.html) (download and open it).*


## Core Philosophy

AuthGuard was developed with a human-centric approach to digital security. We believe that robust protection should not come at the cost of usability. The application combines advanced encryption standards with a clean, intuitive interface to ensure your digital identity remains safe and accessible only to you.

## Principal Features

### Secure Code Generation
The application generates standard 6-digit TOTP codes with 30-second intervals. It is fully compatible with major services including Google, GitHub, AWS, and any other platform following the RFC 6238 standard.

### Advanced Security Architecture
*   **Hardware-Level Encryption**: Your authentication secrets are never stored in plain text. We utilize platform-specific secure enclaves (Keystore on Android and Keychain on iOS) to manage sensitive data.
*   **Biometric Verification**: An optional but highly recommended layer of security that requires fingerprint or facial recognition before displaying your codes.

![Local Authentication](imgs/local%20auth.jpeg)

### Streamlined Account Management
*   **Seamless QR Scanning**: Quickly add new accounts using the integrated camera scanner.
*   **Manual Configuration**: For services where QR codes are unavailable, accounts can be added through a validated manual entry process.

![QR Scanner](imgs/scan%20qr%20page.jpeg)

### Cloud Synchronization
Integrated with Supabase, AuthGuard allows for secure user account management. This ensures that your vault remains protected and synchronized, providing a reliable recovery path should you change devices.

![Login Management](imgs/Login%20page.jpeg)

### Remote Management and Safety
The application includes a remote configuration layer that allows for real-time updates and an emergency "kill switch" functionality. This enables administrators to broadcast critical security messages or temporarily disable the app during essential maintenance.

![Entry Options](imgs/totp%20reading%20options.jpeg)

## Technical Foundation

AuthGuard is built using a modern technology stack to ensure performance and reliability:
*   **Framework**: Flutter
*   **Backend**: Supabase
*   **Storage**: Flutter Secure Storage (AES encryption)
*   **State Management**: Provider
*   **Animations**: Flutter Animate

## Download and Installation

The quickest way to get AuthGuard on your Android device is to download the latest APK:

1.  **Download APK**: Go to the [Releases](https://github.com/oddproblem/Authguard1/releases) page and download `app-release.apk` from the latest version.
2.  **Install**: Open the downloaded file on your Android device. You may need to allow "Install from Unknown Sources" in your browser or file manager settings.

For developers who want to run the code locally:

1.  **Clone**: `git clone https://github.com/oddproblem/Authguard1.git`
2.  **Setup**: Configure your Supabase environment variables in `lib/supabase_initializer.dart`.
3.  **Dependencies**: Run `flutter pub get`.
4.  **Run**: Execute `flutter run --release` on your connected device.

For detailed instructions on setting up Google OAuth or specialized device configurations, please refer to the internal documentation guides provided in the repository.

---

AuthGuard - Simplifying security for everyone.
