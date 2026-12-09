
<div align="center">

  <img src="assets/logo_full.png" alt="logo" width="200" height="auto" />
  <h1>Application mobile Bingo !</h1>
  
  <p>
    A mobile app for a non-profit organization [Bingo !](https://assobingo.fr)
  </p>
    
<h4>
    <a href="">Demo</a>
</h4>
</div>

<br />

<!-- Table of Contents -->
# :notebook_with_decorative_cover: Table of Contents

- [About the Project](#star2-about-the-project)
  * [Screenshots](#camera-screenshots)
  * [Tech Stack](#space_invader-tech-stack)
  * [Features](#dart-features)
  * [Color Reference](#art-color-reference)
  * [Environment Variables](#key-environment-variables)
- [Getting Started](#toolbox-getting-started)
  * [Prerequisites](#bangbang-prerequisites)
  * [Installation](#gear-installation)
- [Usage](#eyes-usage)
- [Roadmap](#compass-roadmap)
- [Contact](#handshake-contact)
- [Acknowledgements](#gem-acknowledgements)

  

<!-- About the Project -->
## :star2: About the Project
The project takes place during a 10-day rush project in our App Designer and Developper Curriculum.
It starts with an interview with Bingo !'s team to fully understand their needs.
App is built from scratch, using mainly Flutter.


<!-- Screenshots -->
### :camera: Screenshots

<div align="center"> 
  <img src="" alt="screenshot" />
</div>


<!-- TechStack -->
### :space_invader: Tech Stack

This app relies on a modern and evolutive architecture, aligned on the official recommandations of **Flutter** :

* **📱 Framework & Langage :** [Flutter](https://flutter.dev) & [Dart](https://dart.dev)
* **🏗️ Architecture & Design Pattern :** **MVVM** (*Model – View – ViewModel*) — *recommended by [Flutter official documentation](https://flutter.dev) to separate user interface and business logic.*
* **🔄 State Management :** [Riverpod](https://riverpod.dev) — *Responsive, secure, and testable application state management.*
* **💾 Data Persistence (Local) :** [SQLite](https://flutter.dev) — *Fast and reliable local storage for offline mode and cache.*
* **☁️ Database Management (Cloud) :** [Firebase](https://google.com) — *Real-time synchronization, authentication, and cloud storage.*

<!-- Features -->
### :dart: Features

- Feature 1
- Feature 2
- Feature 3

<!-- Color Reference -->
### :art: Color Reference

| Color             | Hex                                                                |
| ----------------- | ------------------------------------------------------------------ |
| Primary Color | ![#222831](https://via.placeholder.com/10/222831?text=+) #222831 |
| Secondary Color | ![#393E46](https://via.placeholder.com/10/393E46?text=+) #393E46 |
| Accent Color | ![#00ADB5](https://via.placeholder.com/10/00ADB5?text=+) #00ADB5 |
| Text Color | ![#EEEEEE](https://via.placeholder.com/10/EEEEEE?text=+) #EEEEEE |


<!-- Env Variables -->
### :key: Environment Variables


<!-- Getting Started -->
## 	:toolbox: Getting Started

<!-- Prerequisites -->
### :bangbang: Prerequisites


<!-- Installation -->
### :gear: Installation
💡 **Note:** Depending on your operating system, the installation process may differ, as **Flutter** and **Dart** must be installed natively on your machine.
🔗 **Official Documentation**: [Install Flutter with VS Code](https://docs.flutter.dev/install/with-vs-code)

--- 

## 🛠️ 1. Install System Prerequisites on Ubuntu

Open your terminal (`Ctrl + Alt + T`) and run the following commands to update your system and install the required tools:

```bash
sudo apt-get update -y && sudo apt-get upgrade -y
sudo apt-get install -y curl git unzip xz-utils zip libglu1-mesa
```

## 📦 2. Install and Configure the Flutter & Dart SDK

### 📥 Download and Extract the SDK
1. Visit the manual installation page to download the **latest stable version** of the Flutter SDK:  
   👉 [TDownload the Flutter SDK (Linux)](https://docs.flutter.dev/install/manual)
2. Create a dedicated directory to store the SDK (for example, `~/develop/`):
   ```bash
   mkdir -p ~/develop
   ```
3. Extract the downloaded `.tar.xz` archive into this directory *(adjust the filename according to the downloaded version)* :
   ```bash
   tar -xf ~/Downloads/flutter_linux_3.50.0-stable.tar.xz -C ~/develop/
   ```

### 🔗 Add Flutter to Your PATH Environment Variable
Adding Flutter's `bin` directory to your `PATH` allows you to run the `flutter` and `dart` commands from any terminal.

1. **Check your default shell** by running: :
   ```bash
   echo \$SHELL
   ```
2. **Add the SDK path to your shell configuration file** *(example for **Bash**, Ubuntu's default shell)* :
   ```bash
   echo 'export PATH="HOME/develop/flutter/bin:PATH"' >> ~/.bashrc
   ```
   > ⚠️ *If you extracted Flutter somewhere else, replace `$HOME/develop/flutter/bin` with your absolute path.*
3. **Reload your configuration** (or reload your terminal) :
   ```bash
   source ~/.bashrc
   ```

### ✅ Verify the SDK Installation
Make sure the `flutter` and `dart` commands are recognized by your terminal:

```bash
flutter --version
dart --version
```
---

## 💻 3. Install an IDE (VS Code or Android Studio)

1. Install **Visual Studio Code** or **Android Studio**.
2. Install the official **Flutter** extension (it will automatically install the **Dart** extension).

### 🩺 Final Environment Check with Flutter Doctor
Run the following command to check the overall status of your development environment and identify any missing components:

```bash
flutter doctor
```

<!-- Usage -->
## :eyes: Usage


<!-- Roadmap -->
## :compass: Roadmap

* [x] Client interview
* [x] README setup
* [ ] Specifications
* [x] Organizational tools setup (Trello, Github repo, work environment)

<!-- Contact -->
## :handshake: Contact
Romain GUERREIRO - [![GitHub]](https://github.com/chouinou)
Eden SIOUNATH - [![GitHub]](https://github.com/Esiounath)


<!-- Acknowledgments -->
## :gem: Acknowledgements

 - [Awesome README](https://github.com/matiassingers/awesome-readme)
 - [Emoji Cheat Sheet](https://github.com/ikatyang/emoji-cheat-sheet/blob/master/README.md#travel--places)
