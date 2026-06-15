---
name: solar2d-events-fetch
description: "Fetches Solar2D (Corona SDK) event type documentation. Use when working with event listeners, handling user input, collisions, system events, scene events, or any runtime events. Covers all 42 event types including touch, tap, key, mouse, collision, accelerometer, gyroscope, enterFrame, scene, and more."
---

# Solar2D Event Types Reference

Source: `E:\corona-docs-master\docs-output\23-events.md`

## Input Events

| Event | Description | Listener Target |
|-------|-------------|-----------------|
| touch | Touch/multitouch (began, moved, ended, cancelled). Has id, x, y, xStart, yStart, xDelta, yDelta, pressure | `object:addEventListener("touch")` |
| tap | Tap gesture (single/double tap). Has numTaps, x, y, target | `object:addEventListener("tap")` |
| key | Keyboard/hardware key (down, up). Has keyName, phase, nativeKeyCode, isAltDown, isCtrlDown, isShiftDown | `Runtime:addEventListener("key")` |
| mouse | Mouse events (moved, down, up). Has x, y, scrollX, scrollY, button, isAltDown, isCtrlDown | `Runtime:addEventListener("mouse")` |
| relativeTouch | Relative touch position changes | `Runtime:addEventListener("relativeTouch")` |
| axis | Joystick/gamepad axis movement | `Runtime:addEventListener("axis")` |
| accelerometer | Accelerometer readings. Has xGravity, yGravity, zGravity, xInstant, yInstant, zInstant, isShake | `Runtime:addEventListener("accelerometer")` |
| gyroscope | Gyroscope rotation rate. Has xRotation, yRotation, zRotation (rad/s) | `Runtime:addEventListener("gyroscope")` |
| heading | Compass heading. Has heading, geographicHeading, headingAccuracy | `Runtime:addEventListener("heading")` |
| location | GPS location. Has latitude, longitude, altitude, accuracy, speed, direction | `Runtime:addEventListener("location")` |

## Physics Events

| Event | Description | Listener Target |
|-------|-------------|-----------------|
| collision | Physics collision (began, ended). Has object1, object2, contact, x, y, selfElement, otherElement | `object:addEventListener("collision")` |
| preCollision | Fires before standard collision (same properties) | `object:addEventListener("preCollision")` |
| postCollision | Fires after standard collision (includes impulse info) | `object:addEventListener("postCollision")` |
| particleCollision | Particle-to-body collision. Has object, particle | `object:addEventListener("particleCollision")` |

## Scene & Frame Events

| Event | Description | Listener Target |
|-------|-------------|-----------------|
| enterFrame | Fires every frame. Has time (ms since start). Used for game loops | `Runtime:addEventListener("enterFrame")` |
| lateUpdate | Fires after enterFrame. Good for camera follow, cleanup | `Runtime:addEventListener("lateUpdate")` |
| finalize | Object about to be removed from memory. Has target | `object:addEventListener("finalize")` |
| scene (create) | Composer scene created. Has params | `scene:addEventListener("create")` |
| scene (show) | Composer scene shown. Has phase (will/did), parent | `scene:addEventListener("show")` |
| scene (hide) | Composer scene hidden. Has phase (will/did), parent | `scene:addEventListener("hide")` |
| scene (destroy) | Composer scene destroyed | `scene:addEventListener("destroy")` |

## System Events

| Event | Description | Listener Target |
|-------|-------------|-----------------|
| system | App lifecycle changes. Has type: applicationStart, applicationOpen, applicationResume, applicationSuspend, applicationExit, memoryWarning, unhandledError | `Runtime:addEventListener("system")` |
| memoryWarning | Low memory condition (also via system event) | `Runtime:addEventListener("memoryWarning")` |
| unhandledError | Unhandled Lua error (also via system event) | `Runtime:addEventListener("unhandledError")` |
| resize | Window resize (desktop) | `Runtime:addEventListener("resize")` |
| windowState | Desktop window state change. Has state: minimized, maximized, restored, fullscreen, moving | `Runtime:addEventListener("windowState")` |
| orientation | Device orientation change. Has type with new orientation | `Runtime:addEventListener("orientation")` |
| localization | Locale change. Has language, country | `Runtime:addEventListener("localization")` |
| inputDeviceStatus | Controller connected/disconnected. Has device, phase | `Runtime:addEventListener("inputDeviceStatus")` |

## Media & UI Events

| Event | Description | Listener Target |
|-------|-------------|-----------------|
| timer | Timer tick from performWithDelay. Has count, source | `timer.performWithDelay()` |
| sprite | Sprite animation phase. Has phase: began, loop, ended | `sprite:addEventListener("sprite")` |
| video | Video playback. Has phase: ready, started, ended | `video:addEventListener("video")` |
| userInput | Native text field/box input. Has phase: began, ended, editing, submitted. Also has startPos, endPos, newCharacters, oldText | `textField:addEventListener("userInput")` |
| urlRequest | WebView URL request. Has url, type, targetType, errorCode, isError, isTop, isRedirect | `webView:addEventListener("urlRequest")` |
| popup | Popup display. Has type: shown, hidden | `Runtime:addEventListener("popup")` |
| networkRequest | HTTP request completion. Has isError, status, response, headers, url, phase | `network.request()` |
| networkStatus | Network reachability changes | `Runtime:addEventListener("networkStatus")` |
| completion | Asynchronous operation completion | Various APIs |

## Other Events

| Event | Description | Listener Target |
|-------|-------------|-----------------|
| colorSample | Color sampling result | `display.snapshot:addEventListener("colorSample")` |
| notification | Local/push notification received | `Runtime:addEventListener("notification")` |
| mapAddress | Geocoding result | `map:addEventListener("mapAddress")` |
| mapLocation | Map location request result | `map:addEventListener("mapLocation")` |
| mapMarker | Map marker interaction | `map:addEventListener("mapMarker")` |
| gameNetwork | Game Center / Play Services callback | `gameNetwork.request()` |
| licensing | License verification result. Has isVerified, isError, response | `licensing.verify()` |
| audio | Audio completion events | `audio.play()` |
| completion | General async completion | Various |

## Usage

When you need event documentation:

1. Identify the event type by name (e.g., "touch", "collision", "system")
2. Find the matching entry in the tables above
3. Read the full event property details from `docs-output/23-events.md`
