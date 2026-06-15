---
name: solar2d-guide-fetch
description: "Fetches Solar2D (Corona SDK) guides and tutorials. Use when looking up how Solar2D features work, understanding concepts, workflows, platform setup, or needing guidance beyond raw API reference. Covers graphics, physics, media, events, hardware, distribution, monetization, and programming tutorials."
---

# Solar2D Guide Reference

Source: `E:\corona-docs-master\markdown\guide\`

## Getting Started & Basics

| Topic | Path |
|-------|------|
| App environment (config.lua, build.settings, lifecycle) | markdown/guide/basics/appEnvironment/ |
| Config settings (resolution, scaling, fps, antialiasing) | markdown/guide/basics/configSettings/ |
| Debugging (print, debug tools, error handling, logs) | markdown/guide/basics/debugging/ |
| Optimization (texture memory, object pooling, draw calls) | markdown/guide/basics/optimization/ |
| Installation on macOS | markdown/guide/start/installMac/ |
| Installation on Windows | markdown/guide/start/installWin/ |
| System requirements | markdown/guide/start/systemReqs/ |
| Lua intro for Corona beginners | markdown/guide/start/introLua/ |
| Display groups & coordinate system | markdown/guide/start/displayGroups/ |

## Data Management

| Topic | Path |
|-------|------|
| File I/O (read/write/save, DocumentsDir, ResourcesDir) | markdown/guide/data/readWriteFiles/ |
| Lua File System (directory traversal, file attributes) | markdown/guide/data/LFS/ |
| Lua string manipulation patterns | markdown/guide/data/luaString/ |

## Distribution & Build

| Topic | Path |
|-------|------|
| Build for Android (.apk, .aab, keystore) | markdown/guide/distribution/androidBuild/ |
| Android resources (icons, splash, adaptive icons) | markdown/guide/distribution/androidResources/ |
| Build for iOS (provisioning, certificates, Xcode) | markdown/guide/distribution/iOSBuild/ |
| Build for macOS (.app bundle) | markdown/guide/distribution/macOSBuild/ |
| Build for Windows (Win32 desktop) | markdown/guide/distribution/win32Build/ |
| Build for Apple TV | markdown/guide/distribution/tvos/ |
| Build for Kindle Fire | markdown/guide/distribution/kindleBuild/ |
| Live build (over-the-air updates) | markdown/guide/distribution/liveBuild/ |
| build.settings reference | markdown/guide/distribution/buildSettings/ |
| Advanced build settings | markdown/guide/distribution/advancedSettings/ |
| Launch images / splash screens | markdown/guide/distribution/launchFile/ |
| Localization & i18n | markdown/guide/distribution/localization/ |
| Xcode asset catalogs | markdown/guide/distribution/xcAssets/ |

## Event System

| Topic | Path |
|-------|------|
| Event detection (tap, touch, collision, etc.) | markdown/guide/events/detectEvents/ |
| Multi-touch handling & gestures | markdown/guide/events/touchMultitouch/ |
| Push/remote notifications setup | markdown/guide/events/appNotification/ |

## Graphics & Rendering

| Topic | Path |
|-------|------|
| Display groups (hierarchy, transforms, children) | markdown/guide/graphics/group/ |
| Vector paths (polygon, curves, lineTo/curveTo) | markdown/guide/graphics/path/ |
| Container display objects | markdown/guide/graphics/container/ |
| Anchor points & transforms | markdown/guide/graphics/transform-anchor/ |
| Repeating fills & tiling textures | markdown/guide/graphics/repeatFill/ |
| Render-to-texture (snapshot, FBO) | markdown/guide/graphics/snapshot/ |
| Texture memory management & atlas | markdown/guide/graphics/textureManagement/ |
| Built-in shader effects | markdown/guide/graphics/effects/ |
| Custom shader effects | markdown/guide/graphics/customEffects/ |
| Defining custom effects (shader code) | markdown/guide/graphics/defineEffect/ |
| 3D rendering (camera, model viewer, depth) | markdown/guide/graphics/3D/ |

## Hardware & Platform

| Topic | Path |
|-------|------|
| Game controllers (MFi, HID) | markdown/guide/hardware/gameControllers/ |
| MFi (Made-for-iPhone) controllers | markdown/guide/hardware/mfiControllers/ |
| Apple Transport Security (ATS) | markdown/guide/hardware/appleATS/ |
| OS-level access & system APIs | markdown/guide/hardware/systemOS/ |
| HTML5 / Web plugins | markdown/guide/html5/plugins/ |
| Adaptive scaling (dynamic content scaling) | markdown/guide/system/adaptiveScale/ |
| Custom font usage & registration | markdown/guide/system/customFont/ |

## Media & Animation

| Topic | Path |
|-------|------|
| Display objects overview (primitives, images, text) | markdown/guide/media/displayObjects/ |
| Audio system (channels, effects, streaming) | markdown/guide/media/audioSystem/ |
| Image masks (mask objects, alpha masks) | markdown/guide/media/imageMask/ |
| Image sheets (frame-based animation, texture packing) | markdown/guide/media/imageSheets/ |
| Sprite animation (sequences, frame events, flipbook) | markdown/guide/media/spriteAnimation/ |
| Animation library (tweening, sequences, chaining) | markdown/guide/media/animationLibrary/ |
| Transition library (easing, chaining, callbacks) | markdown/guide/media/transitionLib/ |

## Physics

| Topic | Path |
|-------|------|
| Physics world setup (gravity, scale, debug draw) | markdown/guide/physics/physicsSetup/ |
| Physics bodies (dynamic, static, kinematic, shapes) | markdown/guide/physics/physicsBodies/ |
| Physics joints (pivot, distance, piston, weld, etc.) | markdown/guide/physics/physicsJoints/ |
| Collision detection (contact, pre/post, sensors) | markdown/guide/physics/collisionDetection/ |
| Physics limitations & known issues | markdown/guide/physics/limitations/ |

## Monetization

| Topic | Path |
|-------|------|
| In-App Purchases (products, receipts, restore) | markdown/guide/monetization/IAP/ |
| Ad monetization (banners, interstitials, ad networks) | markdown/guide/monetization/monetization/ |

## Programming Tutorials

| Topic | Path |
|-------|------|
| Corona programming introduction | markdown/guide/programming/intro/ |
| Tutorial 01 — Hello World | markdown/guide/programming/01/ |
| Tutorial 02 — Display objects | markdown/guide/programming/02/ |
| Tutorial 03 — Events & listeners | markdown/guide/programming/03/ |
| Tutorial 04 — Physics | markdown/guide/programming/04/ |
| Tutorial 05 — Audio | markdown/guide/programming/05/ |
| Tutorial 06 — Composer scenes | markdown/guide/programming/06/ |
| Tutorial 07 — Widgets | markdown/guide/programming/07/ |
| Tutorial 08 — Data persistence | markdown/guide/programming/08/ |

## Social Integration

| Topic | Path |
|-------|------|
| Facebook SDK setup | markdown/guide/social/setupFacebook/ |
| Facebook API usage (login, share, requests) | markdown/guide/social/usingFacebook/ |

## Composer Scene Management

| Topic | Path |
|-------|------|
| Composer guide (scene lifecycle, overlays, transitions) | markdown/guide/system/composer/ |

## Usage

When you need guide-level documentation:

1. Identify the topic (e.g., "image sheets", "physics setup", "Android build")
2. Find the matching entry in the tables above
3. Read the corresponding `.markdown` file(s) from the specified path under `markdown/guide/`
4. Present key concepts, code examples, and workflow steps
