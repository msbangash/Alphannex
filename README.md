# Alphannex
What if there was a mobile app with real-time capabilities that allows the user to navigate the common information and resources of their university of choice? Introducing Alphannex! Our motivation to develop and architect this android application using Google technologies stemmed from our own experiences as student leaders and observing those around us. We found a repetitive issue in navigating higher education and believe this app can solve this issue. We currently boast some features such as a search functionality to find your university of choice, realtime cloud capabilities, a dynamic database, find a club and its team members, a club meeting times, zoom and linkdln integration, find a department and its faculty, and we are continuously working on creating a better user experience
### YouTube demo link
[![Watch the video](https://img.youtube.com/vi/q-wWA4fWeTg/default.jpg)](https://youtu.be/q-wWA4fWeTg)

### Review our well documented project! 
https://github.com/mbangash1neiu/Alphannex/blob/master/pdfs/Alphannex.pdf

### Review our previous iteration Guideology IO, its not as fancy as Alphannex, no search functionality!
[![Watch the video](https://img.youtube.com/vi/Qa_xLrrTD_g/default.jpg)](https://youtu.be/Qa_xLrrTD_g)

### Environment
- **Flutter** (Channel stable, 2.10.4, on Microsoft Windows [Version 10.0.22000.556], locale en-US)
- **Android toolchain** - develop for Android devices (Android SDK version 31.0.0-rc2)
- **Visual Studio** - develop for Windows (Visual Studio Build Tools 2019 16.11.11)
- **Android Studio** (version 4.1)
- **VS Code** (version 1.65.2)

### Directly importable packages in pubspec.yaml
```
google_fonts: ^2.3.1
firebase_core:
cloud_firestore:
firebase_auth:
```
## Getting Started
### install VS Code https://code.visualstudio.com/
### install extensions in VS Code
```
flutter
dart
material icon theme
```
### download flutter and unzip https://docs.flutter.dev/get-started/install

### add your flutter\bin to PATH
```
C:\Users\YourUserName\Downloads\flutter_windows_2.10.3-stable\flutter\bin
```
### check for issues in platform dependencies
```
flutter doctor
```
### to test the app we used an android device and scrcpy…. https://github.com/Genymobile/scrcpy
```
Windows: https://github.com/Genymobile/scrcpy/releases/download/v1.23/scrcpy-win64-v1.23.zip
macOS: brew install scrcpy
Linux: apt install scrcpy 
```
### download source code directly or clone repo 
```
git init
```
```
git remote add origin https://github.com/mbangash1neiu/Alphannex.git
```
```
git clone https://github.com/mbangash1neiu/Alphannex.git
```
### open source code directory with VS Code or terminal then
```
flutter pub get
```
```
flutter run
```
### record screen via scrcpy (.mp4 or .mkv)
```
scrcpy --record file.mp4
```
```
scrcpy -r file.mkv
```
