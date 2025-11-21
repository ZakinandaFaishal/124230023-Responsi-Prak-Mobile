# TokoKu - E-Commerce Mobile App

Aplikasi mobile e-commerce modern yang dibangun dengan Flutter, terinspirasi dari desain Tokopedia.

## 👤 Author

**Zaki Nanda Purnomo**  
**NIM: 124230023**

## ✨ Fitur Utama

### 🔐 Autentikasi

- **Login & Register**: Validasi form dengan penyimpanan lokal menggunakan Hive
- **Session Management**: Menggunakan SharedPreferences untuk menyimpan status login
- **Logout**: Hapus session dan kembali ke halaman login

### 🛍️ Produk & Kategori

- **Tampilan Produk**: Grid modern dengan gambar, nama, dan harga
- **Detail Produk**: Informasi lengkap dengan carousel gambar dan deskripsi
- **Kategori**: Filter produk berdasarkan kategori yang tersedia
- **Search**: Pencarian produk dengan search bar yang responsif

### 🛒 Keranjang Belanja

- **Add to Cart**: Tambah produk ke keranjang dengan quantity
- **Cart Management**: Lihat, edit, dan hapus item dari keranjang
- **Persistent Storage**: Cart tersimpan menggunakan Hive database
- **Empty State**: UI yang menarik saat keranjang kosong

### 👤 Profil Pengguna

- **Profile Picture**: Upload foto profil dari kamera atau galeri
- **User Information**: Tampilan informasi pribadi yang terstruktur
- **Settings Menu**: Menu pengaturan dengan navigasi yang intuitif

### 🎨 UI/UX Modern

- **Material Design 3**: Menggunakan komponen terbaru Material Design
- **Tokopedia-inspired**: Desain yang terinspirasi dari aplikasi e-commerce populer
- **Custom Theme**: Skema warna hijau (#42A351) yang konsisten
- **Responsive Design**: Tampilan yang optimal di berbagai ukuran layar

## 🛠️ Teknologi yang Digunakan

### Framework & Language

- **Flutter**: ^3.24.5
- **Dart**: Bahasa pemrograman utama

### State Management & Storage

- **Hive**: ^2.2.3 - Database lokal untuk user dan cart data
- **SharedPreferences**: ^2.3.2 - Penyimpanan session dan preferences

### Network & API

- **HTTP**: ^1.1.0 - HTTP client untuk REST API
- **DummyJSON API**: External API untuk data produk

### Media & File Handling

- **Image Picker**: ^1.0.4 - Akses kamera dan galeri untuk foto profil

### Development Tools

- **Path Provider**: ^2.1.1 - Manajemen file path
- **Flutter Lints**: ^3.0.0 - Code quality dan style guide

## 🚀 Cara Menjalankan Aplikasi

### Prerequisites

- Flutter SDK (versi 3.24.5 atau lebih baru)
- Android Studio / VS Code
- Android Emulator atau perangkat fisik
- iOS Simulator (untuk macOS)

### Instalasi

1. Clone repository ini:

```bash
git clone [repository-url]
cd responsi_124230023
```

2. Install dependencies:

```bash
flutter pub get
```

3. Jalankan aplikasi:

```bash
flutter run
```

### Build untuk Production

```bash
# Android APK
flutter build apk --release

# iOS (hanya di macOS)
flutter build ios --release
```

## 📱 Screenshots

### Login & Register

- Form login dengan validasi input
- Form register untuk pengguna baru
- UI modern dengan card design

### Home & Products

- Grid produk dengan layout responsive
- Search bar dan kategori filter
- Loading states yang smooth

### Cart & Checkout

- Tampilan cart dengan item management
- Quantity adjustment dan total calculation
- Empty state dengan call-to-action

### Profile

- Upload foto profil dari kamera/galeri
- Informasi pengguna yang terstruktur
- Menu pengaturan dengan navigasi

## 🗂️ Struktur Folder

```
lib/
├── main.dart                 # Entry point aplikasi
├── models/
│   └── product.dart          # Model data produk
├── services/
│   └── api_service.dart      # Service untuk API calls
├── storage/
│   ├── user_storage.dart     # Hive storage untuk user
│   ├── cart_storage.dart     # Hive storage untuk cart
│   └── storage_service.dart  # Service manager untuk storage
└── pages/
    ├── login_page.dart       # Halaman login
    ├── register_page.dart    # Halaman register
    ├── home_page.dart        # Halaman utama
    ├── detail_page.dart      # Detail produk
    ├── cart_page.dart        # Keranjang belanja
    └── profile_page.dart     # Profil pengguna
```

## 🔧 Konfigurasi

### Android Permissions

File: `android/app/src/main/AndroidManifest.xml`

- CAMERA: Akses kamera untuk foto profil
- READ_EXTERNAL_STORAGE: Membaca file dari galeri
- WRITE_EXTERNAL_STORAGE: Menyimpan file (Android ≤ 28)

### iOS Permissions

File: `ios/Runner/Info.plist`

- NSCameraUsageDescription: Akses kamera
- NSPhotoLibraryUsageDescription: Akses galeri foto

## 🌐 API Integration

### DummyJSON API Endpoints

- **Products**: `https://dummyjson.com/products`
- **Categories**: `https://dummyjson.com/products/categories`
- **Search**: `https://dummyjson.com/products/search?q={query}`
- **Category Filter**: `https://dummyjson.com/products/category/{category}`

### Data Models

```dart
class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final String thumbnail;
  final List<String> images;
  final String category;
  // ... dan field lainnya
}
```

## 📱 Fitur Platform Spesifik

### Android

- Material Design 3 components
- Adaptive icons
- Permission handling

### iOS

- Cupertino design elements
- iOS-specific navigation
- Privacy permission descriptions

## 🔒 Data Security

- **Local Storage**: Menggunakan Hive untuk enkripsi data lokal
- **Session Management**: Token session yang aman
- **Input Validation**: Validasi form di client-side
- **No Sensitive Data**: Tidak menyimpan data sensitif di local storage

## 🚧 Pengembangan Selanjutnya

### Fitur yang Direncanakan

- [ ] Push notifications
- [ ] Wishlist produk
- [ ] Payment integration
- [ ] Order history
- [ ] Product reviews
- [ ] Dark mode theme
- [ ] Multi-language support

### Improvement

- [ ] Unit testing
- [ ] Integration testing
- [ ] Performance optimization
- [ ] Accessibility improvements
- [ ] Analytics integration

## 📄 Lisensi

Proyek ini dibuat untuk keperluan akademik sebagai tugas kuliah.

---

**TokoKu v1.0.0** - Modern E-Commerce Mobile App  
Developed with ❤️ using Flutter
