
<div align="center">

  <img src="assets/logo_full.png" alt="logo" width="200" height="auto" />
  <h1>Application mobile Bingo !</h1>
  
  <p>
    A mobile app for a non-profit organization [Bingo !](https://assobingo.fr)
  </p>
  
  
<!-- Badges -->
<p>
  <a href="https://github.com/Louis3797/awesome-readme-template/graphs/contributors">
    <img src="https://img.shields.io/github/contributors/Louis3797/awesome-readme-template" alt="contributors" />
  </a>
  <a href="">
    <img src="https://img.shields.io/github/last-commit/Louis3797/awesome-readme-template" alt="last update" />
  </a>
  <a href="https://github.com/Louis3797/awesome-readme-template/network/members">
    <img src="https://img.shields.io/github/forks/Louis3797/awesome-readme-template" alt="forks" />
  </a>
  <a href="https://github.com/Louis3797/awesome-readme-template/stargazers">
    <img src="https://img.shields.io/github/stars/Louis3797/awesome-readme-template" alt="stars" />
  </a>
  <a href="https://github.com/Louis3797/awesome-readme-template/issues/">
    <img src="https://img.shields.io/github/issues/Louis3797/awesome-readme-template" alt="open issues" />
  </a>
  <a href="https://github.com/Louis3797/awesome-readme-template/blob/master/LICENSE">
    <img src="https://img.shields.io/github/license/Louis3797/awesome-readme-template.svg" alt="license" />
  </a>
</p>
   
<h4>
    <a href="https://github.com/Louis3797/awesome-readme-template/">Demo</a>
  <span> · </span>
    <a href="https://github.com/Louis3797/awesome-readme-template">Documentation</a>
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
* **💾 Persistance des données (Local) :** [SQLite](https://flutter.dev) — *Fast and reliable local storage for offline mode and cache.*
* **☁️ Gestion de base de données (Cloud) :** [Firebase](https://google.com) — *Real-time synchronization, authentication, and cloud storage.*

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
<<<<<<< HEAD
---
## 📦 2. Installer et configurer le SDK Flutter & Dart
### 📥 Télécharger et extraire le SDK
1. Rendez-vous sur la page d'installation manuelle pour télécharger la **dernière version stable** du SDK Flutter :  
   👉 [Télécharger le SDK Flutter (Linux)](https://docs.flutter.dev/install/manual)
2. Créez un répertoire dédié pour stocker le SDK (par exemple `~/develop/`) :
=======

## 📦 2. Install and Configure the Flutter & Dart SDK

### 📥 Download and Extract the SDK
1. Visit the manual installation page to download the **latest stable version** of the Flutter SDK:  
   👉 [TDownload the Flutter SDK (Linux)](https://docs.flutter.dev/install/manual)
2. Create a dedicated directory to store the SDK (for example, `~/develop/`):
>>>>>>> 2023ad1 (update README.md with general infos, translation)
   ```bash
   mkdir -p ~/develop
   ```
3. Extract the downloaded `.tar.xz` archive into this directory *(adjust the filename according to the downloaded version)* :
   ```bash
   tar -xf ~/Downloads/flutter_linux_3.50.0-stable.tar.xz -C ~/develop/
   ```
<<<<<<< HEAD
### 🔗 Ajouter Flutter à votre variable `PATH`
Ajouter le dossier `bin` de Flutter à votre `PATH` vous permet d'exécuter les commandes `flutter` et `dart` depuis n'importe quel terminal.
1. **Vérifiez votre shell par défaut** en exécutant :
=======

### 🔗 Add Flutter to Your PATH Environment Variable
Adding Flutter's `bin` directory to your `PATH` allows you to run the `flutter` and `dart` commands from any terminal.

1. **Check your default shell** by running: :
>>>>>>> 2023ad1 (update README.md with general infos, translation)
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
<<<<<<< HEAD
### ✅ Valider l'installation du SDK
Vérifiez que les commandes `flutter` et `dart` sont bien reconnues par votre terminal :
=======

### ✅ Verify the SDK Installation
Make sure the `flutter` and `dart` commands are recognized by your terminal:

>>>>>>> 2023ad1 (update README.md with general infos, translation)
```bash
flutter --version
dart --version
```
---
<<<<<<< HEAD
## 💻 3. Installer l'IDE (VS Code ou Android Studio)
1. Installez **Visual Studio Code** ou **Android Studio**.
2. Ajoutez l'extension officielle **Flutter** (elle installera automatiquement l'extension **Dart**).
### 🩺 Diagnostic final avec Flutter Doctor
Exécutez la commande suivante pour vérifier l'état global de votre environnement et identifier les éventuels composants manquants :
```bash
flutter doctor
```
## 🛠️ 1. Installer les prérequis système sur MacOS
## 🍏 Installation de Flutter & Dart sur macOS

> 🔗 **Documentation officielle :** [Installer Flutter manuellement sur macOS](https://flutter.dev)
---
### 🛠️ 1. Installer les prérequis système
1. **Installer les outils en ligne de commande Xcode** *(inclut Git)* :  
   Ouvrez votre terminal et exécutez la commande suivante :
   ```bash
   xcode-select --install
   ```
   > 💡 *Une fenêtre de confirmation s'affiche : cliquez sur **Installer**, puis sur **Terminé** une fois l'opération achevée. Si Git est déjà installé sur votre Mac, vous pouvez passer cette étape.*

2. **Installer un éditeur de code (IDE)** :  
   Téléchargez **Visual Studio Code**, **Android Studio** ou **Xcode** selon vos plateformes cibles.
---
### 📦 2. Télécharger et extraire le SDK Flutter
> ⚠️ **Note pour les Mac Intel :** Flutter déprécie progressivement la prise en charge des processeurs Intel (x64). Les futures versions nécessiteront une puce **Apple Silicon (M1/M2/M3/M4)**.
1. **Vérifier l'architecture de votre Mac :**  
   Cliquez sur le menu **Apple () > À propos de ce Mac** et repérez la ligne **Puce** (*Apple Silicon / ARM64*) ou **Processeur** (*Intel*).
2. **Télécharger l'archive correspondante :**  
   Récupérez la dernière version stable sur l'[archive officielle du SDK Flutter](https://flutter.dev).
3. **Créer un dossier dédié et extraire le SDK :**  
   Créez le répertoire `~/develop/` et décompressez l'archive `.zip` téléchargée *(adaptez le nom du fichier selon votre version et votre puce)* :
   ```bash
   mkdir -p ~/develop
   unzip ~/Downloads/flutter_macos_3.50.0-stable.zip -d ~/develop/
   ```
---
### 🔗 3. Ajouter Flutter à votre variable `PATH` (Zsh)
> 💡 *Ces étapes concernent **Zsh**, le shell par défaut sur macOS.*
1. **Ajouter le dossier `bin` de Flutter à votre fichier `~/.zprofile` :**  
   Exécutez cette commande pour créer ou mettre à jour le fichier automatiquement :
   ```bash
   echo 'export PATH="HOME/develop/flutter/bin:PATH"' >> ~/.zprofile
   ```
   > ⚠️ *Si vous avez extrait Flutter dans un autre dossier, remplacez `$HOME/develop/flutter/bin` par votre chemin absolu.*
2. **Appliquer les modifications :**  
   Rechargez votre profil Zsh (ou fermez et rouvrez complètement votre terminal et vos IDE) :
   ```bash
   source ~/.zprofile
   ```
---
### ✅ 4. Valider l'installation

1. **Vérifier les versions de Flutter et Dart :**
   ```bash
   flutter --version
   dart --version
   ```
2. **Lancer le diagnostic complet :**
   ```bash
   flutter doctor
   ```
---
## 🚀 Démarrer le projet
### 📥 1. Récupérer le code source (Git)
* **Si vous installez le projet pour la première fois (Clone) :**
```bash
git clone git@github.com:chouinou/Bingo_mobile.git
cd Bingo_mobile
```
* **Si le projet est déjà sur votre machine (Pull) :**
```bash
git pull origin main
```
> 💡 *Remplacez `main` par le nom de votre branche de travail si nécessaire.*
---
### 📦 2. Installer les dépendances (Packages)
Une fois dans le dossier du projet, téléchargez tous les packages requis (Riverpod, SQLite, Firebase, etc.) :
```bash
flutter pub get update
flutter pub get upgrade
flutter pub get
```
---

=======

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

Romain GUERREIRO - [![GitHub](assets/github.png)](https://github.com/chouinou)
Eden SIOUNATH - [![GitHub](assets/github.png)](https://github.com/Esiounath)


<!-- Acknowledgments -->
## :gem: Acknowledgements

 - [Awesome README](https://github.com/matiassingers/awesome-readme)
 - [Emoji Cheat Sheet](https://github.com/ikatyang/emoji-cheat-sheet/blob/master/README.md#travel--places)
>>>>>>> 2023ad1 (update README.md with general infos, translation)
