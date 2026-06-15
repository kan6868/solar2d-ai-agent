# display.* API Reference

## Properties

### display.actualContentHeight
The height in Corona content units of the screen. Depends on the `scale` setting in `config.lua`.

### display.actualContentWidth
The width in Corona content units of the screen. Depends on the `scale` setting in `config.lua`.

### display.contentCenterX
The center of the content area along the x axis. Equivalent to `display.contentWidth * 0.5`.

### display.contentCenterY
The center of the content area along the y axis. Equivalent to `display.contentHeight * 0.5`.

### display.contentHeight
A read-only property representing the height of the content area in pixels.

### display.contentScaleX
The ratio between content pixel and screen pixel width.

### display.contentScaleY
The ratio between content pixel and screen pixel height.

### display.contentWidth
A read-only property representing the width of the content area in pixels.

### display.currentStage
A reference to the current stage object, which is the root group for all display objects.

### display.fps
Current framerate of the running application.

### display.imageSuffix
Returns the suffix used by the dynamic image selection feature. Returns `nil` if content scaling is 1.

### display.pixelHeight
The pixel height of the screen.

### display.pixelWidth
The pixel width of the screen.

### display.safeActualContentWidth / display.safeActualContentHeight
The width/height in content units of the screen minus safe area insets.

### display.safeScreenOriginX / display.safeScreenOriginY
The top-left origin of the safe screen area.

### display.screenOriginX / display.screenOriginY
Returns the x/y origin of the screen.

### display.statusBarHeight
Returns the height of the status bar.

### display.topStatusBarContentHeight
Returns the content height of the top status bar.

### display.viewableContentHeight / display.viewableContentWidth
Returns the viewable content height/width (excluding letterbox area).

---

## Functions

### display.capture( displayObject, options )
Captures a display object/group and returns it as a new display object. Optionally saves to photo library.
- `displayObject` (required) - The object to capture
- `options` (optional) - Table with `saveToPhotoLibrary` (boolean) and `captureOffscreenArea` (boolean)

### display.captureBounds( screenBounds [, saveToPhotoLibrary] )
Captures a portion of the screen defined by bounds and returns it as a new display object.
- `screenBounds` (required) - Table with `xMin, xMax, yMin, yMax`
- `saveToPhotoLibrary` (optional) - Boolean

### display.captureScreen( [saveToPhotoLibrary] )
Captures the entire screen and returns it as a new display object.
- `saveToPhotoLibrary` (optional) - Boolean

### display.colorSample( x, y, listener )
Gets the color of a pixel on screen. Returns RGBA values via listener.
- `x, y` (required) - Coordinates in content space
- `listener` (required) - Listener function receiving `event.r, event.g, event.b, event.a`

### display.getCurrentStage()
Returns a reference to the current stage object (root group for all display objects).

### display.getDefault( key )
Gets default display values.
- Keys: `"anchorX"`, `"anchorY"`, `"background"`, `"fillColor"`, `"strokeColor"`, `"lineColor"`, `"magTextureFilter"`, `"minTextureFilter"`, `"textureWrapX"`, `"textureWrapY"`, `"isNativeTextBoxFontSizeScaled"`, `"isNativeTextFieldFontSizeScaled"`, `"isExternalTextureRetina"`, `"isImageSheetFrameTrimCorrected"`

### display.getSafeAreaInsets()
Returns top, left, bottom, right safe area insets in content units.

### display.loadRemoteImage( url, method, listener [, params], destFilename [, baseDir] [, x, y] )
Downloads a remote image and creates a display object from it.
- `url` (required) - URL to the image
- `method` (required) - `"GET"` or `"POST"`
- `listener` (required) - Callback receiving `event.response, event.target, event.isError`
- `params` (optional) - Table with `headers` and `body`
- `destFilename` (required) - File name to save
- `baseDir` (optional) - Base directory constant
- `x, y` (optional) - Position for the new display object

### display.newCircle( [parent,] x, y, radius )
Creates a circle vector object.
```lua
local circle = display.newCircle( 100, 100, 50 )
```

### display.newContainer( x, y, width, height )
Creates a container (masked group) for display objects.
```lua
local container = display.newContainer( 100, 100, 200, 200 )
```

### display.newEmbossedText( options )
Creates an embossed text object.
```lua
local text = display.newEmbossedText( { text="Hello", x=100, y=100, font=native.systemFont, fontSize=24 } )
```

### display.newEmitter( options )
Creates a particle emitter object.
```lua
local emitter = display.newEmitter( "particle.png", 100, 100 )
```

### display.newGroup()
Creates a new GroupObject (container for display objects).
```lua
local group = display.newGroup()
```

### display.newImage( filename [, baseDir] [, x, y] )
Creates an image display object from a file.
```lua
local image = display.newImage( "image.png", 100, 100 )
```

### display.newImageRect( filename [, baseDir] , width, height [, x, y] )
Creates an image display object with specific dimensions.
```lua
local image = display.newImageRect( "image.png", 100, 100 )
```

### display.newLine( x1, y1, x2, y2, ... )
Creates a line vector object. Multiple point pairs can be specified.
```lua
local line = display.newLine( 0, 0, 100, 100 )
line.strokeWidth = 5
```

### display.newMesh( options )
Creates a mesh object with custom vertex data.
```lua
local mesh = display.newMesh( { x=100, y=100, data={...} } )
```

### display.newPolygon( [parent,] x, y, vertices )
Creates a polygon vector object.
```lua
local poly = display.newPolygon( 100, 100, { 0,-50, 50,50, -50,50 } )
```

### display.newRect( [parent,] x, y, width, height )
Creates a rectangle vector object.
```lua
local rect = display.newRect( 100, 100, 200, 50 )
```

### display.newRoundedRect( [parent,] x, y, width, height, cornerRadius )
Creates a rounded rectangle vector object.
```lua
local rect = display.newRoundedRect( 100, 100, 200, 50, 10 )
```

### display.newSnapshot( [parent,] x, y, width, height )
Creates a snapshot object for off-screen rendering.
```lua
local snap = display.newSnapshot( 100, 100, 200, 200 )
```

### display.newSprite( [parent,] imageSheet, sequenceData )
Creates a sprite object from an image sheet.
```lua
local sprite = display.newSprite( imageSheet, { name="walk", start=1, count=4, time=500 } )
```

### display.newText( options )
Creates a text display object.
```lua
local text = display.newText( "Hello", 100, 100, native.systemFont, 24 )
```

### display.remove( object )
Removes a display object (or array of objects) from the screen.

### display.save( displayObject, filename [, baseDir] )
Saves a display object to an image file.
```lua
display.save( myObject, "capture.png", system.DocumentsDirectory )
```

### display.setDefault( key, value )
Sets default display values (colors, anchors, texture filters).

### display.setDrawMode( mode )
Sets the draw mode for all display objects. Accepts: `"wireframe"`, `"wireframeOverlit"`, or `"normal"`.

### display.setStatusBar( mode )
Sets the status bar visibility. Accepts: `display.HiddenStatusBar`, `display.DefaultStatusBar`, or `display.TranslucentStatusBar`.
