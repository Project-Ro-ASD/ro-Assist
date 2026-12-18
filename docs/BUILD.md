# Build & Testing Guide

This guide describes building, testing, and validating **ro-Assist** on Fedora
44 or a compatible Ro-ASD development system.

---

## 1. Prerequisites

- CMake 3.21 or newer
- A C++17 compiler (`gcc-c++` or Clang)
- Ninja (recommended by the bundled CMake presets)
- Qt 6.7 or newer: Core, Gui, Widgets, Qml, Quick, QuickControls2, DBus, Test;
  LinguistTools builds the translations
- At run time: Kirigami (`kf6-kirigami`) and the Qt image formats plugin
  (`qt6-qtimageformats`, for the WebP scene frames)

### Fedora 44

```bash
sudo dnf install -y \
  cmake ninja-build gcc-c++ \
  qt6-qtbase-devel qt6-qtdeclarative-devel qt6-qttools-devel \
  kf6-kirigami qt6-qtimageformats \
  desktop-file-utils appstream rpm-build
```

---

## 2. Build from Source

```bash
git clone https://github.com/Project-Ro-ASD/ro-Assist.git
cd ro-Assist

cmake --preset default
cmake --build --preset default
```

The default preset writes build output to `build/ninja`. To use an independent
build tree instead:

```bash
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel
```

Run the application from a preset build with:

```bash
./build/ninja/ro-assist
```

---

## 3. Tests

The project uses QtTest and CTest. The smoke tests run the real application on
Qt's offscreen platform: they open every page and check that every scene frame
loads, in Turkish, English and Arabic (right-to-left).

```bash
ctest --preset default
```

For a manually configured build tree:

```bash
ctest --test-dir build --output-on-failure
```

The unit tests cover desktop-id and package-id validation, app detection,
the https-only link rule and the "tour seen" flag.

### Translations

Source strings are English. After changing a string, refresh the `.ts` files
and fill in the translations:

```bash
cmake --build build/ninja --target update_translations
```

### Screenshots

```bash
QT_QPA_PLATFORM=offscreen ./build/ninja/ro-assist --page 3 --language tr \
  --screenshot store.png --screenshot-delay 4000
```

---

## 4. Packaging Validation

RPM packaging is defined in `packaging/rpm/ro-assist.spec`; CPack metadata is
also kept in `CMakeLists.txt`. Fedora 44 package acceptance requirements are
documented in [fedora44-packaging-note.md](fedora44-packaging-note.md).

Before publishing an RPM, validate the built artifact in a clean Fedora 44
environment:

```bash
rpm -qpl ro-assist-*.rpm
rpm -qpR ro-assist-*.rpm
```

The package must expose `/usr/bin/ro-assist` and
`/usr/libexec/ro-assist/ro-assist`; private Qt ABI dependencies are rejected.
