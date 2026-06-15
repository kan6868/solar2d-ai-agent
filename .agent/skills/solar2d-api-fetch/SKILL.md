---
name: solar2d-api-fetch
description: "Fetches Solar2D (Corona SDK) API documentation. Use when working with Solar2D engine APIs like display, physics, audio, network, composer, widget, graphics, or any other library API. Not for guides or conceptual topics."
---

# Solar2D API Reference

Documentation source: `E:\corona-docs-master\docs-output\` (generated from `markdown/api/`)

## Core Display & Objects

| Library | File |
|---------|------|
| display.* — Display Objects (Rect, Circle, Image, Text, Group, Snapshot, Sprite, FBO, Line, Mask) | docs-output/01-display-api.md |
| composer.* — Scene Management (newScene, gotoScene, showOverlay, hideOverlay, removeScene) | docs-output/04-composer-api.md |
| widget.* — UI Widgets (button, scrollView, tableView, slider, pickerWheel, progressView, segmentedControl, spinner, stepper, switch, tabBar) | docs-output/05-widget-api.md |

## Physics Engine

| Library | File |
|---------|------|
| physics.* — Physics World (addBody, newJoint, setGravity, setDrawMode, rayCast, query) | docs-output/03-physics-api.md |
| physics bodies — Body Types (dynamic, static, kinematic, density, friction, bounce, shapes) | docs-output/03-physics-api.md |
| physics joints — Joint Types (pivot, distance, piston, friction, weld, wheel, pulley, touch, rope, gear) | docs-output/03-physics-api.md |
| physics particles — LiquidFun (createParticle, createGroup, particle collision) | docs-output/03-physics-api.md |

## Audio

| Library | File |
|---------|------|
| audio.* — Audio System (loadSound, loadStream, play, stop, pause, resume, volume, effects, channels, mixing) | docs-output/02-audio-api.md |

## Graphics & Media

| Library | File |
|---------|------|
| graphics.* — Graphics API (newTexture, newMask, newShader, pixels) | docs-output/15-graphics-api.md |
| media.* — Media API (camera, video, audio capture, music, web popup) | docs-output/17-media-api.md |
| native.* — Native UI (alert, textField, textBox, mapView, webView, video, systemFont) | docs-output/18-native-api.md |

## Data & File Operations

| Library | File |
|---------|------|
| io.* — File I/O (open, read, write, close, paths, directory operations) | docs-output/16-io-api.md |
| json.* — JSON (decode, encode, prettify) | docs-output/14-json-api.md |
| lfs.* — Lua File System (attributes, dir, mkdir, rmdir, chdir, touch) | docs-output/22-small-libraries.md |
| sqlite3.* — SQLite Database (open, exec, nrows, prepare, close) | docs-output/22-small-libraries.md |

## Networking & Communication

| Library | File |
|---------|------|
| network.* — HTTP Requests (request, download, cancel, setStatusListener) | docs-output/13-network-api.md |
| socket.* — TCP Networking (connect, bind, receive, send, dns.toip) | docs-output/22-small-libraries.md |
| facebook.* — Facebook SDK (login, logout, request, showDialog) | docs-output/22-small-libraries.md |

## Math & Utilities

| Library | File |
|---------|------|
| math.* — Math Functions (all standard + Random) | docs-output/06-math-api.md |
| string.* — String Utilities (all standard + trim, split, urlEncode, patternEscape) | docs-output/10-string-api.md |
| table.* — Table Utilities (all standard Lua table functions) | docs-output/11-table-api.md |
| transition.* — Tweening (to, from, cancel, pause, resume, blink, dissolve, fade) | docs-output/08-transition-api.md |
| timer.* — Timers (performWithDelay, pause, resume, cancel, tween) | docs-output/09-timer-api.md |
| easing.* — Easing Functions (linear, quad, cubic, quart, quint, sine, expo, circ, elastic, back, bounce) | docs-output/22-small-libraries.md |
| crypto.* — Crypto/Hashing (digest, encode, HMAC) | docs-output/20-crypto-api.md |

## System & Platform

| Library | File |
|---------|------|
| system.* — System API (getInfo, setPreferences, idleTimer, clipboard, openURL, vibrate) | docs-output/07-system-api.md |
| os.* — OS Functions (time, date, clock, difftime, execute, rename, remove, tmpdir) | docs-output/21-os-api.md |
| global.* — Global Functions (print, type, tonumber, pairs, ipairs, etc.) | docs-output/12-global-api.md |
| package.* — Module System (path, cpath, loaded, preload, seeall) | docs-output/22-small-libraries.md |

## Store & Licensing

| Library | File |
|---------|------|
| store.* — In-App Purchases (init, loadProducts, purchase, finishConsumption, restore, canLoadProducts) | docs-output/19-store-api.md |
| licensing.* — Google Play Licensing (init, verify) | docs-output/22-small-libraries.md |

## Ads, Social & Game Services

| Library | File |
|---------|------|
| ads.* — Advertising (init, show, hide, isLoaded) | docs-output/22-small-libraries.md |
| gameNetwork.* — Game Center / Play Services (init, request, show) | docs-output/22-small-libraries.md |

## Usage

When you need API documentation:

1. Identify the library/namespace (e.g., `display`, `physics`, `audio`)
2. Find the matching entry in the tables above
3. Read the corresponding file from `docs-output/`
4. The file contains all function signatures, parameters, code examples, and property descriptions
