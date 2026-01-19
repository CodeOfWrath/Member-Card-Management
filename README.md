# 🎴 Member Card Management




Application mobile de gestion de cartes de membres pour associations et organisations. Créez, gérez et organisez facilement les cartes de membres de votre association avec une interface intuitive et moderne.

## 📱 À Propos

Member Card Management est une application Flutter complète conçue pour simplifier la gestion des membres d'associations, clubs, organisations ou groupes communautaires. L'application permet de créer des cartes de membres numériques, de gérer les informations des adhérents et de suivre leurs statuts d'adhésion.

### 🎯 Cas d'usage

- **Associations sportives** - Gestion des licenciés et adhérents
- **Clubs sociaux** - Suivi des membres actifs
- **Organisations étudiantes** - Gestion des cartes étudiantes
- **Groupes communautaires** - Organisation des participants
- **Entreprises** - Gestion des badges employés

## ✨ Fonctionnalités

### Gestion des Membres
- ✅ Création et modification de profils membres
- ✅ Stockage des informations personnelles (nom, prénom, email, téléphone)
- ✅ Attribution de numéros de membres uniques
- ✅ Gestion des photos de profil
- ✅ Catégorisation des membres (actif, inactif, suspendu)

### Cartes Numériques
- ✅ Génération automatique de cartes de membres
- ✅ Design personnalisable des cartes
- ✅ Code QR unique pour chaque membre
- ✅ Export et partage de cartes
- ✅ Vérification rapide de l'adhésion

## 🛠️ Technologies Utilisées

- **Flutter** - Framework cross-platform
- **Dart** - Langage de programmation
- **Material Design** - Design moderne et cohérent
- **Local Storage** - Persistance des données
- **QR Code Generator** - Génération de codes QR

## 📋 Prérequis

Assurez-vous d'avoir installé les éléments suivants :

- Flutter SDK (≥ 3.0.0)
- Dart SDK (≥ 2.17.0)
- Android Studio / Xcode (pour le développement)
- Un émulateur ou appareil physique

## 🚀 Installation

### 1. Cloner le dépôt

```bash
git clone https://github.com/CodeOfWrath/Member-Card-Management.git
cd Member-Card-Management
```

### 2. Installer les dépendances

```bash
flutter pub get
```

### 3. Vérifier l'installation

```bash
flutter doctor
```

### 4. Lancer l'application

```bash
# Sur émulateur/appareil connecté
flutter run

# Pour Android spécifiquement
flutter run -d android

# Pour iOS spécifiquement
flutter run -d ios
```

## 📂 Structure du Projet

```
Member-Card-Management/
├── android/              # Configuration Android
├── ios/                  # Configuration iOS
├── lib/                  # Code source principal
│   ├── main.dart         # Point d'entrée
│   ├── Pages/          # Écrans de l'application
│   │   ├── CardPreviewPage.dart
│   │   ├── CheckPage.dart
│   │   ├── HomePage.dart
│   │   ├── LastResultPage.dart
│   │   └── NewCardPage.dart
│   ├── Widgets/          # Widgets réutilisables
│   │   ├── BoutonWidget.dart
│   │   ├── CheckResultWidget.dart
│   │   └── NewCardResultWidget.dart
│   └── Services/         # Services et logique métier
│       └── FirebaseService.dart
├── Assets/               # Ressources (images, icônes)
├── test/                 # Tests unitaires et widgets
├── pubspec.yaml          # Dépendances du projet
└── README.md             # Documentation
```

## 🎨 Captures d'Écran

<div align="center">
  <table>
    <tr>
      <td align="center"><b>Écran d'accueil</b></td>
      <td align="center"><b>Creer un Membre</b></td>
      <td align="center"><b>Carte Numérique</b></td>
      <td align="center"><b>Scan du QR code</b></td>
    </tr>
    <tr>
      <td><img src="screenshots/1.jpg" width="250" alt="Écran d'accueil"/></td>
      <td><img src="screenshots/2.jpg" width="250" alt="Creer un Membre"/></td>
      <td><img src="screenshots/3.jpg" width="250" alt="Carte Numérique"/></td>
      <td><img src="screenshots/4.jpg" width="250" alt="Scan du QR code"/></td>
    </tr>
  </table>
</div>

## 💾 Modèle de Données

### Member (Membre)

```dart
class Member {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String memberNumber;
  final DateTime joinDate;
  final String? photoUrl;
  final MemberStatus status;
  final String? category;
  
  Member({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.memberNumber,
    required this.joinDate,
    this.photoUrl,
    this.status = MemberStatus.active,
    this.category,
  });
}

enum MemberStatus {
  active,
  inactive,
  suspended,
  expired
}
```


## 📱 Build Production

### Android (APK)

```bash
flutter build apk --release
```

### Android (App Bundle)

```bash
flutter build appbundle --release
```

### iOS

```bash
flutter build ios --release
```

## 🔧 Configuration

### Personnalisation des Cartes

Modifiez les constantes :

```
COMPANY_NAME, logo...
```

### Base de Données Locale

L'application stocke les cartes généré dans l'espace de stockage local de l'appareil.

## 🤝 Contribution

Les contributions sont les bienvenues ! Voici comment participer :

## 📝 Roadmap

### Version 1.0 (Actuel)
- [x] Création et gestion des membres
- [x] Génération de cartes numériques
- [x] Scanner de QR codes

## 🐛 Problèmes Connus

- La génération de QR codes peut être lente sur les appareils anciens
- L'import de photos haute résolution peut augmenter la taille de la base de données

Pour signaler un bug, [créez une issue](https://github.com/CodeOfWrath/Member-Card-Management/issues/new).


## 👨‍💻 Auteur

<div align="center">
  <img src="https://github.com/CodeOfWrath.png" width="100" style="border-radius: 50%;" alt="CodeOfWrath"/>

### **CodeOfWrath**

💬 Discussions : [GitHub Discussions](https://github.com/CodeOfWrath/Member-Card-Management/discussions)  
🐛 Bugs : [Report an Issue](https://github.com/CodeOfWrath/Member-Card-Management/issues/new)


</div>

---

<div align="center">

### ⭐ Si ce projet vous aide dans la gestion de vos membres, donnez-lui une étoile !

**Made with ❤️ and Flutter by CodeOfWrath**

</div>