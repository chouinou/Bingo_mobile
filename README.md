## 🧱 Stack Technique & Architecture

Cette application repose sur une architecture moderne et évolutive, alignée sur les recommandations officielles de **Flutter** :

* **📱 Framework & Langage :** [Flutter](https://flutter.dev) & [Dart](https://dart.dev)
* **🏗️ Architecture & Design Pattern :** **MVVM** (*Model – View – ViewModel*) — *Recommandé par la [documentation officielle de Flutter](https://flutter.dev) pour une séparation claire entre l'interface utilisateur et la logique métier.*
* **🔄 Gestion d'état (State Management) :** [Riverpod](https://riverpod.dev) — *Gestion réactive, sécurisée et testable de l'état de l'application.*
* **💾 Persistance des données (Local) :** [SQLite](https://flutter.dev) — *Stockage local rapide et fiable pour le mode hors-ligne et le cache.*
* **☁️ Gestion de base de données (Cloud) :** [Firebase](https://google.com) — *Synchronisation en temps réel, authentification et stockage cloud.*

---

# 🚀 Guide d'installation de Flutter & Dart sur Ubuntu

> 💡 **Note :** Selon votre système d'exploitation, l'installation peut différer car **Flutter** et **Dart** doivent être installés nativement sur votre machine.
> 🔗 **Documentation officielle :** [Installer Flutter avec VS Code](https://docs.flutter.dev/install/with-vs-code)

---

## 🛠️ 1. Installer les prérequis système sur Ubuntu

Ouvrez votre terminal (`Ctrl + Alt + T`) et exécutez les commandes suivantes pour mettre à jour le système et installer les outils indispensables :

```bash
sudo apt-get update -y && sudo apt-get upgrade -y
sudo apt-get install -y curl git unzip xz-utils zip libglu1-mesa
```
---
## 📦 2. Installer et configurer le SDK Flutter & Dart
### 📥 Télécharger et extraire le SDK
1. Rendez-vous sur la page d'installation manuelle pour télécharger la **dernière version stable** du SDK Flutter :  
   👉 [Télécharger le SDK Flutter (Linux)](https://docs.flutter.dev/install/manual)
2. Créez un répertoire dédié pour stocker le SDK (par exemple `~/develop/`) :
   ```bash
   mkdir -p ~/develop
   ```
3. Extrayez l'archive `.tar.xz` téléchargée dans ce dossier *(adaptez le nom du fichier selon la version téléchargée)* :
   ```bash
   tar -xf ~/Downloads/flutter_linux_3.50.0-stable.tar.xz -C ~/develop/
   ```
### 🔗 Ajouter Flutter à votre variable `PATH`
Ajouter le dossier `bin` de Flutter à votre `PATH` vous permet d'exécuter les commandes `flutter` et `dart` depuis n'importe quel terminal.
1. **Vérifiez votre shell par défaut** en exécutant :
   ```bash
   echo \$SHELL
   ```
2. **Ajoutez le chemin du SDK à votre profil** *(exemple pour **Bash**, le shell par défaut d'Ubuntu)* :
   ```bash
   echo 'export PATH="HOME/develop/flutter/bin:PATH"' >> ~/.bashrc
   ```
   > ⚠️ *Si vous avez extrait Flutter ailleurs, remplacez `$HOME/develop/flutter/bin` par votre chemin absolu.*
3. **Rechargez votre configuration** (ou redémarrez votre terminal) :
   ```bash
   source ~/.bashrc
   ```
### ✅ Valider l'installation du SDK
Vérifiez que les commandes `flutter` et `dart` sont bien reconnues par votre terminal :
```bash
flutter --version
dart --version
```
---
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

