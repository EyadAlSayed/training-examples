# Flutter Assets (Images and SVGs) Example

This example demonstrates how to integrate and use static assets like images and SVG files in a Flutter project.

## 🛠 Setup Steps

To use assets in Flutter, you must perform the following steps:

### 1. Folder Structure
Create a folder in your project root to hold your assets. For example:
- `assets/images/` (e.g., `batter fly.jpg`)
- `assets/icons/` (e.g., `user.svg`)

### 2. Configuration in `pubspec.yaml`
Register your asset folders under the `flutter` section:
```yaml
flutter:
  uses-material-design: true
  assets:
    - assets/images/
    - assets/icons/
```

### 3. SVG Support
For SVG files, you need the **`flutter_svg`** package:
```yaml
dependencies:
  flutter_svg: ^2.0.10+1
```

## 🚀 Topics Covered in the Example

### 1. Raster Images (PNG/JPG)
- **`Image.asset()`**: Loading local images from the assets folder.
- **`errorBuilder`**: Handling cases where the asset file might be missing.

### 2. Vector Graphics (SVG)
- **`SvgPicture.asset()`**: Rendering high-quality vector graphics.
- **`colorFilter`**: Dynamically changing the color of an SVG icon/illustration.
- **`placeholderBuilder`**: Showing a loading indicator while the SVG is processing.

### 3. Remote Images
- **`Image.network()`**: Loading and caching images from a URL.
- **`loadingBuilder`**: Providing visual feedback during the network fetch.

## How to Run
```bash
flutter run lib/flutter_assets_example.dart
```
