# Adding Logo to Sambag Inventory Manager

This guide explains how to add your custom logo to the app in various places.

## 📱 App Launcher Icon (Most Important)

### Method 1: Manual Replacement

Replace these files with your logo in different sizes:

**Android:**

```
android/app/src/main/res/mipmap-hdpi/ic_launcher.png (72x72)
android/app/src/main/res/mipmap-mdpi/ic_launcher.png (48x48)
android/app/src/main/res/mipmap-xhdpi/ic_launcher.png (96x96)
android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png (144x144)
android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png (192x192)
```

**iOS (if building for iOS):**

```
ios/Runner/Assets.xcassets/AppIcon.appiconset/
(Multiple sizes required - see Contents.json in that folder)
```

### Method 2: Using flutter_launcher_icons Package (Recommended)

1. Add to pubspec.yaml:

```yaml
dev_dependencies:
  flutter_launcher_icons: ^0.13.1

flutter_launcher_icons:
  android: "launcher_icon"
  ios: true
  image_path: "assets/logos/app_icon.png" # Your 1024x1024 logo
  min_sdk_android: 21
```

2. Run: `flutter pub get`
3. Run: `flutter pub run flutter_launcher_icons:main`

## 🎨 In-App Logos

### Step 1: Add Your Logo Files

Place your logo files in `assets/logos/` directory:

```
assets/logos/
├── logo.png (512x512 - main logo)
├── logo_small.png (128x128 - small version)
├── logo_horizontal.png (horizontal layout)
└── logo_white.png (for dark backgrounds)
```

### Step 2: Update pubspec.yaml

The assets are already configured in pubspec.yaml:

```yaml
flutter:
  assets:
    - assets/logos/
```

### Step 3: Use in Code

The app already includes:

1. **AppLogo Widget** - for standalone logos
2. **AppLogoHorizontal Widget** - for app bars
3. **Current AppBar** - already uses the horizontal logo widget

## 🔧 Customization Options

### Replace Placeholder Logo in AppBar

In `lib/widgets/app_logo.dart`, uncomment and modify:

```dart
// Replace this:
Container(
  // ... placeholder styling
)

// With this:
Image.asset(
  'assets/logos/logo_horizontal.png',
  height: height,
)
```

### Replace Placeholder Logo in General Use

In `lib/widgets/app_logo.dart`, uncomment:

```dart
Image.asset(
  'assets/logos/logo.png',
  width: size,
  height: size,
),
```

## 🌟 Logo Usage Examples

### 1. In AppBar (Already Implemented)

```dart
AppBar(
  title: const AppLogoHorizontal(height: 32),
)
```

### 2. In Splash Screen

```dart
const AppLogo(
  size: 120,
  showText: true,
)
```

### 3. In Empty States

```dart
const AppLogo(
  size: 80,
  showText: false,
)
```

## 🛠️ Logo Design Guidelines

### App Icon Requirements:

- **Size:** 1024x1024 pixels minimum
- **Format:** PNG with transparency
- **Style:** Simple, recognizable at small sizes
- **Colors:** High contrast, avoid fine details

### In-App Logo Requirements:

- **Main Logo:** 512x512 pixels
- **Small Logo:** 128x128 pixels
- **Horizontal:** Width varies, height ~100-200px
- **Format:** PNG or SVG
- **Background:** Transparent

## 🔗 Useful Tools

### Logo Creation:

- Canva: https://canva.com
- Figma: https://figma.com
- Adobe Illustrator

### Icon Generation:

- App Icon Generator: https://appicon.co/
- Icon Kitchen: https://icon.kitchen/
- MakeAppIcon: https://makeappicon.com/

## 📝 Next Steps

1. **Create/Design your logo** in 1024x1024 size
2. **Generate app icons** using online tools
3. **Save logo variants** in `assets/logos/` folder
4. **Replace placeholder code** in `app_logo.dart`
5. **Test on device** to ensure proper display
6. **Run `flutter clean && flutter pub get`** after adding assets

## 🎯 Current Status

✅ Asset folders created
✅ pubspec.yaml configured
✅ Logo widgets created
✅ AppBar updated with logo widget
✅ Ready for your custom logo files

Just add your logo files and uncomment the relevant code sections!
