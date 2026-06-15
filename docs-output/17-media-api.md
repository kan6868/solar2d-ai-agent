# media.* API Reference

## Functions

### media.capturePhoto( listener )
Opens the device camera to capture a photo. Listener receives event with `target` (display object) or `isError`.
```lua
local function onComplete( event )
    if event.target then
        -- event.target is the captured photo as a display object
    end
end
media.capturePhoto( onComplete )
```

### media.captureVideo( listener )
Opens the device camera to capture a video.

### media.getMusicVolume()
Returns current music volume level.

### media.hasMediaSource( mediaSourceType )
Checks if a media source is available: `"photoLibrary"`, `"camera"`, `"videoRecording"`.

### media.newRecording( [listener] )
Creates a new audio/video recording object.

### media.playEventSound( fileName [, baseDir] )
Plays a short event sound effect.

### media.playVideo( path [, baseDir] [, screenCorner] )
Plays a video file.

### media.selectPhoto( listener )
Opens the photo library to select an existing photo.

### media.selectVideo( listener )
Opens the photo library to select an existing video.

### media.setMusicVolume( volume )
Sets music volume (0.0 to 1.0).

### media.show( mediaSourceType [, listener] )
Opens a specific media source: `"photoLibrary"`, `"camera"`, `"videoRecording"`.
