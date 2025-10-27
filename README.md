# Super IP

[![Pub Version](https://img.shields.io/pub/v/super_ip.svg)](https://pub.dev/packages/super_ip)
[![Dart SDK](https://img.shields.io/badge/Dart-%3E%3D3.8.0-blue)](https://dart.dev)

A modern Dart package for working with the **IP protocol stack**, including:
- IPv4
- IPv6
- ICMP
- TCP
- UDP

Built on top of [`super_raw`](https://pub.dev/packages/super_raw) for high-performance binary encoding and decoding.

---

## 🚀 Features

✅ Fully null-safe  
✅ Compatible with Dart 3.8+  
✅ Implements low-level IP/TCP/UDP parsing and utilities  
✅ Provides a clean, type-safe API for raw network data

---

## 📦 Installation

Add to your `pubspec.yaml`:

```yaml
dependencies:
  super_ip: ^0.1.0
```

Then run:

```bash
dart pub get
```

---

## 🧠 Example

```dart
import 'package:super_ip/super_ip.dart';

void main() {
  final ipv4 = IPv4Packet.fromBytes([
    0x45, 0x00, 0x00, 0x54, // header + payload length
    // ...
  ]);

  print('Version: ${ipv4.version}');
  print('Source: ${ipv4.source}');
  print('Destination: ${ipv4.destination}');
}
```

---

## 🧩 Dependencies
- [`super_raw`](https://pub.dev/packages/super_raw): efficient binary data manipulation.
- [`meta`](https://pub.dev/packages/meta): annotations for better type safety.

---

## 🛠 Development

Run tests:

```bash
dart test
```

Run analysis:

```bash
dart analyze
```

---

## 📄 License
MIT © 2025 [dab246](https://github.com/dab246)
