# graphics.* API Reference

## Functions

### graphics.newImageSheet( filename [, baseDir], options )
Creates an image sheet for sprite animation and frame-based widgets.
- `filename` - Image file path
- `baseDir` - Base directory (optional)
- `options` - Table with:
  - `width`, `height` (frame dimensions)
  - `numFrames` (total frames)
  - `sheetContentWidth`, `sheetContentHeight` (image dimensions)
  - `frames` (array of frame rects: `{ x, y, width, height }`)

```lua
local sheet = graphics.newImageSheet( "sprites.png", {
    width = 64, height = 64, numFrames = 4,
    sheetContentWidth = 256, sheetContentHeight = 64
} )
```

### graphics.newMask( filename [, baseDir] )
Creates a mask object from an image file.

### graphics.newOutline( alphaThreshold, imageSheetOrFilename [, frameIndex] )
Generates a polygon outline from an image for use with `physics.addBody()`.

```lua
local outline = graphics.newOutline( 2, "star.png" )
physics.addBody( star, { outline=outline } )
```

### graphics.newTexture( options )
Creates a new texture from raw data. Options:
- `width`, `height` - Dimensions
- `pixels` - Raw pixel data
- `filename` - Source file

### graphics.defineEffect( options )
Defines a custom shader effect. Options:
- `category` - `"filter"` or `"generator"`
- `name` - Effect name
- `fragment` - Fragment shader code
- `vertex` - Vertex shader code (optional)
- `params` - Default parameter values

---

## Properties

### graphics.activeTextureUnits
Returns the number of active texture units available.

### graphics.textureLimits
Returns a table with texture size limits.
