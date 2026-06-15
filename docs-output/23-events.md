# Event Types Reference

## collision
Physics collision event. Added via `object:addEventListener( "collision" )` or `Runtime:addEventListener( "collision" )`.

**Properties:**
- `event.name` - String `"collision"`
- `event.phase` - `"began"` or `"ended"`
- `event.target` / `event.object1` - First object in collision
- `event.other` / `event.object2` - Second object in collision
- `event.selfElement` / `event.element1` - Element index of first object
- `event.otherElement` / `event.element2` - Element index of second object
- `event.x`, `event.y` - Collision position
- `event.contact` - PhysicsContact object (manipulate bounce, friction)

---

## touch
Touch event. Added via `object:addEventListener( "touch" )`.

**Properties:**
- `event.name` - String `"touch"`
- `event.phase` - `"began"`, `"moved"`, `"ended"`, `"cancelled"`
- `event.target` - The touched display object
- `event.id` - Unique touch identifier (for multitouch)
- `event.x`, `event.y` - Current touch position
- `event.xStart`, `event.yStart` - Initial touch position
- `event.xDelta`, `event.yDelta` - Distance from start
- `event.pressure` - Touch pressure (3D Touch on iOS)
- `event.time` - Milliseconds since app start

---

## tap
Tap event. Added via `object:addEventListener( "tap" )`.

**Properties:**
- `event.name` - String `"tap"`
- `event.numTaps` - Number of consecutive taps
- `event.x`, `event.y` - Tap position
- `event.target` - The tapped display object

---

## key
Key event. Added via `Runtime:addEventListener( "key" )`.

**Properties:**
- `event.name` - String `"key"`
- `event.phase` - `"down"` or `"up"`
- `event.keyName` - Key name string (e.g. `"back"`, `"volumeUp"`, `"space"`, `"return"`, `"a"`, etc.)
- `event.nativeKeyCode` - Platform-specific key code
- `event.descriptor` - Unique key descriptor string
- `event.device` - InputDevice reference
- `event.isAltDown`, `event.isCtrlDown`, `event.isShiftDown`, `event.isCommandDown` - Modifier keys

Return `true` to override the OS default behavior (e.g., prevent Android back from exiting).

---

## mouse
Mouse event. Added via `Runtime:addEventListener( "mouse" )`.

**Properties:**
- `event.name` - String `"mouse"`
- `event.phase` - `"moved"`, `"down"`, `"up"`
- `event.x`, `event.y` - Mouse position
- `event.scrollX`, `event.scrollY` - Scroll wheel delta
- `event.button` - `"left"`, `"right"`, `"middle"`
- `event.time` - Event time
- `event.isAltDown`, `event.isCtrlDown`, `event.isShiftDown`, `event.isCommandDown`

---

## accelerometer
Accelerometer event. Added via `Runtime:addEventListener( "accelerometer" )`.

**Properties:**
- `event.name` - String `"accelerometer"`
- `event.xGravity`, `event.yGravity`, `event.zGravity` - Gravity vector components
- `event.xInstant`, `event.yInstant`, `event.zInstant` - Instantaneous acceleration
- `event.isShake` - Boolean indicating a shake gesture

---

## gyroscope
Gyroscope event. Added via `Runtime:addEventListener( "gyroscope" )`.

**Properties:**
- `event.name` - String `"gyroscope"`
- `event.xRotation`, `event.yRotation`, `event.zRotation` - Rotation rate in radians/second

---

## enterFrame
Frame update event. Added via `Runtime:addEventListener( "enterFrame" )`.
- `event.name` - String `"enterFrame"`
- `event.time` - Time in milliseconds since app launch

Fires once per frame (every display refresh cycle). Used for game loops.

---

## system
System event. Added via `Runtime:addEventListener( "system" )`.

**Properties:**
- `event.name` - String `"system"`
- `event.type` - Event type string:
  - `"applicationStart"` - App has started
  - `"applicationOpen"` - App opened from URL
  - `"applicationResume"` - App resumed from background
  - `"applicationSuspend"` - App suspended (going to background)
  - `"applicationExit"` - App is exiting
  - `"memoryWarning"` - Low memory condition
  - `"unhandledError"` - An unhandled Lua error occurred

---

## scene
Scene events dispatched by the Composer library.

### create
- `event.name` - String `"create"`
- `event.params` - Custom parameters passed from `gotoScene()` or `showOverlay()`

### show
- `event.name` - String `"show"`
- `event.phase` - `"will"` (about to appear) or `"did"` (fully on screen)
- `event.parent` - Parent scene reference (overlay only)

### hide
- `event.name` - String `"hide"`
- `event.phase` - `"will"` (about to hide) or `"did"` (fully hidden)
- `event.parent` - Parent scene reference (overlay only)

### destroy
- `event.name` - String `"destroy"`

---

## timer
Timer event from `timer.performWithDelay()`.
- `event.name` - String `"timer"`
- `event.count` - The current iteration count
- `event.source` - The timer object

---

## networkRequest
Network request event. Properties:
- `event.name` - String `"networkRequest"`
- `event.isError` - Boolean error flag
- `event.status` - HTTP status code (e.g. 200)
- `event.response` - Response body string
- `event.headers` - Response headers table
- `event.url` - Request URL
- `event.phase` - For progress: `"started"`, `"progress"`, `"ended"`

---

## sprite
Sprite animation event. Added via `spriteObj:addEventListener( "sprite" )`.
- `event.name` - String `"sprite"`
- `event.phase` - `"began"`, `"loop"`, `"ended"`

---

## orientation
Device orientation event.
- `event.name` - String `"orientation"`
- `event.type` - New orientation value

---

## localization
Locale change event.
- `event.name` - String `"localization"`
- `event.language` - New language code
- `event.country` - New country code

---

## resize
Window resize event (desktop).
- `event.name` - String `"resize"`

---

## popup
Popup display event.
- `event.name` - String `"popup"`
- `event.type` - `"shown"` or `"hidden"`

---

## userInput
Native text field/box input event.
- `event.name` - String `"userInput"`
- `event.phase` - `"began"`, `"ended"`, `"editing"`, `"submitted"`
- `event.startPos` - Cursor start position
- `event.endPos` - Cursor end position
- `event.newCharacters` - Added text
- `event.oldText` - Previous full text

---

## urlRequest
WebView URL request event.
- `event.name` - String `"urlRequest"`
- `event.url` - Requested URL
- `event.type` - `"linkClicked"`, `"formSubmitted"`, `"frameRedirected"`, `"reload"`, `"other"`
- `event.targetType` - `"parent"`, `"new"`, `"current"`
- `event.errorCode` - Error code if request failed
- `event.isError` - Boolean error flag
- `event.isTop` - Boolean for main frame
- `event.isRedirect` - Boolean for redirect

---

## video
Video playback event.
- `event.name` - String `"video"`
- `event.phase` - `"ready"`, `"started"`, `"ended"`

---

## windowState
Desktop window state event.
- `event.name` - String `"windowState"`
- `event.state` - `"minimized"`, `"maximized"`, `"restored"`, `"fullscreen"`, `"moving"`

---

## heading
Compass heading event.
- `event.name` - String `"heading"`
- `event.heading` - Heading in degrees (magnetic)
- `event.geographicHeading` - True north heading
- `event.headingAccuracy` - Accuracy in degrees

---

## location
GPS location event.
- `event.name` - String `"location"`
- `event.latitude`, `event.longitude` - Coordinates
- `event.altitude` - Altitude in meters
- `event.accuracy` - Accuracy in meters
- `event.speed` - Speed in meters/second
- `event.direction` - Direction in degrees
- `event.time` - Timestamp
- `event.isError` - Error flag

---

## inputDeviceStatus
Game controller/input device connection event.
- `event.name` - String `"inputDeviceStatus"`
- `event.device` - InputDevice reference
- `event.phase` - `"connected"` or `"disconnected"`

---

## preCollision / postCollision
Additional physics collision events. Same properties as `collision` event.
- `preCollision` - Fires before standard collision
- `postCollision` - Fires after standard collision (provides collision impulse info)

---

## particleCollision
Particle-to-body collision event for particle systems.
- `event.name` - String `"particleCollision"`
- `event.object` - The display object involved
- `event.particle` - The particle index

---

## Other Events

### finalize
Fires when a display object is about to be removed from memory.
- `event.name` - String `"finalize"`
- `event.target` - The object being finalized

### lateUpdate
Fires after `enterFrame`, good for camera follow or cleanup.
- `event.name` - String `"lateUpdate"`

### memoryWarning
Fires when the OS sends a low memory warning.
- `event.name` - String `"memoryWarning"`

### licensing
Licensing verification result event.
- `event.name` - String `"licensing"`
- `event.provider` - Provider name
- `event.isVerified` - Boolean
- `event.isError` - Boolean
- `event.errorType` - Error type string
- `event.response` - Server response
- `event.expiration` - Cache expiration
