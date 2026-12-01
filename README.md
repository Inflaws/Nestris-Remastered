
# Nestris Remastered

A modernized version of the classic NES Tetris experience, focused on preserving the original gameplay while making it more comfortable to play on modern Windows PCs.

## About

Nestris Remastered is a community-driven project based on [Nestris x86](https://github.com/rosskidson/nestris_x86).

The goal is simple: preserve the feel of the original NES Tetris while improving compatibility and usability on modern hardware.

### Features

- Classic NES Tetris gameplay
- Original visual style and game assets
- Widescreen 16:9 window
- Centered original 256-pixel-wide game area
- Fullscreen support
- Hidden mouse cursor during gameplay
- Persistent settings and key bindings
- ESC key to exit the game
- Windows Release build
- Easy installation and uninstallation

## Screenshots

*Screenshots coming soon.*

## Installation

1. Download the latest `NestrisRemastered-Setup` installer from the [Releases](../../releases) page.
2. Run the installer.
3. Follow the installation instructions.
4. Launch Nestris Remastered from the Start Menu or desktop shortcut.

## Controls

Controls and key bindings can be configured in the in-game settings menu.

Press **ESC** to exit the game.

## Building from Source

### Requirements

- Windows 10 or later
- CMake
- Ninja
- Microsoft Visual C++ Build Tools
- vcpkg
- yaml-cpp
- SDL and SDL_mixer dependencies

### Build Instructions

Clone the repository:

```bash
git clone --recurse-submodules https://github.com/Inflaws/nestris-remastered.git
cd nestris-remastered
```

Configure the Release build:

```bash
cmake -S . -B build-release -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_TOOLCHAIN_FILE=C:/vcpkg/scripts/buildsystems/vcpkg.cmake
```

Build the project:

```bash
cmake --build build-release
```

The executable will be generated in:

```text
build-release/nestris_x86.exe
```

## Project Philosophy

Nestris Remastered is not about reinventing Tetris.

It is about preserving a classic experience, improving its usability, and making it accessible on modern computers without losing what made the original special.

## Credits

- Original project: [Nestris x86](https://github.com/rosskidson/nestris_x86)
- Remaster and modifications: **Muffins Productions**

## License

This project is based on Nestris x86. Please refer to the original repository and its license for the applicable licensing terms.
