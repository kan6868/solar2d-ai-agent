# system.* API Reference

## Constants (Directories)

### system.ApplicationSupportDirectory
For storing files that persist between sessions but are not user-visible. Backed up on iOS.

### system.CachesDirectory
For files that persist across launches but are NOT backed up on iOS.

### system.DocumentsDirectory
For user-visible files that persist between sessions. Backed up on iOS.

### system.ResourceDirectory
The app's resource directory (read-only, where bundled files live).

### system.TemporaryDirectory
For temporary files that don't need to persist.

---

## Properties

### system.orientation
String identifying device orientation: `"portrait"`, `"landscapeLeft"`, `"portraitUpsideDown"`, `"landscapeRight"`, `"faceUp"`, `"faceDown"`.

---

## Functions

### system.activate( feature )
Activates system features: `"multitouch"`, `"controllerUserInteraction"`.
```lua
system.activate( "multitouch" )
```

### system.cancelNotification( notification )
Cancels a local notification (deprecated - use Notifications plugin).

### system.canOpenURL( url )
Returns `true` if a URL can be opened via `system.openURL()`.
```lua
if system.canOpenURL( "fb://feed" ) then
    system.openURL( "fb://feed" )
end
```

### system.deactivate( feature )
Deactivates system features: `"multitouch"`, `"controllerUserInteraction"`.

### system.deletePreferences( category, preferenceNames )
Deletes preferences from storage. Category: `"app"`.

### system.getIdleTimer()
Returns whether the application idle timer is enabled.

### system.getInfo( property )
Returns system information. Common properties:
- `"appName"` - App display name
- `"appVersionString"` - App version
- `"architectureInfo"` - CPU architecture
- `"bundleID"` - Bundle/package identifier
- `"deviceID"` - Unique device ID
- `"environment"` - `"simulator"`, `"device"`, or `"browser"`
- `"maxTextureSize"` - Max texture width/height
- `"textureMemoryUsed"` - Texture memory in bytes
- `"manufacturer"` - Device manufacturer
- `"model"` - Device model
- `"name"` - Human-readable device name
- `"platform"` - `"android"`, `"ios"`, `"macos"`, `"tvos"`, `"win32"`, `"html5"`
- `"platformVersion"` - OS version string
- `"targetAppStore"` - `"apple"`, `"amazon"`, `"google"`, `"windows"`, `"none"`
- `"androidApiLevel"` - Android API level (integer)
- `"androidAppVersionCode"` - Android version code
- `"darkMode"` - Boolean for dark mode support
- GPU info: `"GL_VENDOR"`, `"GL_RENDERER"`, `"GL_VERSION"`, `"GL_SHADING_LANGUAGE_VERSION"`, `"GL_EXTENSIONS"`

### system.getInputDevices()
Returns an array of InputDevice objects currently connected.

### system.getPreference( category, name [, type] )
Gets preferences. Categories: `"app"`, `"locale"`, `"ui"`.
```lua
system.getPreference( "locale", "language" )  -- "en"
```

### system.getTimer()
Returns time in milliseconds since app launch.

### system.hasEventSource( eventName )
Returns `true` if the system delivers events for the given source.
- Sources: `"accelerometer"`, `"gyroscope"`, `"heading"`, `"inputDeviceStatus"`, `"key"`, `"location"`, `"mouse"`, `"multitouch"`, `"orientation"`, `"collision"`, `"preCollision"`, `"postCollision"`, `"particleCollision"`

### system.newEventDispatcher()
Creates a new EventDispatcher for custom event communications.

### system.openURL( url )
Opens a URL in the browser, email, or phone app.
```lua
system.openURL( "https://solar2d.com/" )
system.openURL( "mailto:test@test.com" )
system.openURL( "tel:123-456-7890" )
```

### system.pathForFile( filename [, baseDirectory] )
Generates an absolute path using system-defined directories.
```lua
local path = system.pathForFile( "data.txt", system.DocumentsDirectory )
```

### system.scheduleNotification( options )
Schedules a local notification (deprecated - use Notifications plugin).

### system.setAccelerometerInterval( interval )
Sets the accelerometer update interval in milliseconds.

### system.setGyroscopeInterval( interval )
Sets the gyroscope update interval in milliseconds.

### system.setIdleTimer( enabled )
Enables/disables the idle timer (controls screen sleep).

### system.setLocationAccuracy( accuracy )
Sets GPS accuracy: `"best"`, `"nearestTenMeters"`, `"hundredMeters"`, `"kilometer"`, `"threeKilometers"`.

### system.setLocationThreshold( threshold )
Sets the minimum distance (meters) for location update events.

### system.setPreferences( category, preferences )
Writes preferences to storage. Category: `"app"`.
```lua
system.setPreferences( "app", { myKey = "value", myNum = 123 } )
```

### system.setTapDelay( delay )
Sets the tap interval in milliseconds for detecting double-taps.

### system.vibrate()
Causes the device to vibrate.
