# audio.* API Reference

## Overview
The audio library provides sound and music playback capabilities, supporting both loaded and streaming audio.

## Properties

### audio.freeChannels
The number of channels currently available (not playing or paused).

### audio.reservedChannels
The number of reserved channels.

### audio.totalChannels
Total number of channels. Default is 32.

### audio.unreservedFreeChannels
Number of free channels excluding reserved channels.

### audio.unreservedUsedChannels
Number of in-use channels excluding reserved channels.

### audio.usedChannels
Number of channels currently in use (playing or paused).

---

## Functions

### audio.dispose( audioHandle )
Releases audio memory associated with a handle.

### audio.fade( [options] )
Fades a playing sound to a specified volume over time.
- Options: `channel`, `time` (ms), `volume`
```lua
audio.fade( { channel=1, time=5000, volume=0.5 } )
```

### audio.fadeOut( [options] )
Stops a playing sound after fading to minimum volume.
- Options: `channel`, `time` (ms)

### audio.findFreeChannel( [startChannel] )
Finds an available channel. Returns channel number or 0.

### audio.getDuration( audioHandle )
Returns total time in milliseconds. Returns -1 if unknown.

### audio.getMaxVolume( options )
Gets the maximum volume for a specific channel.

### audio.getMinVolume( options )
Gets the minimum volume for a specific channel.

### audio.getVolume( [options] )
Gets volume for a specific channel or master (`{ channel=0 }`).

### audio.isChannelActive( channel )
Returns `true` if channel is playing or paused.

### audio.isChannelPaused( channel )
Returns `true` if channel is paused.

### audio.isChannelPlaying( channel )
Returns `true` if channel is currently playing.

### audio.loadSound( audioFileName [, baseDir] )
Loads an entire audio file into memory. Returns a handle. Can be played simultaneously on multiple channels.

### audio.loadStream( audioFileName [, baseDir] )
Loads a file as streaming audio (read in chunks). Cannot be shared across channels.

### audio.pause( [channel] )
Pauses playback on a channel (or all channels). Returns number paused.

### audio.play( audioHandle [, options] )
Plays audio on a channel.
- Options: `channel`, `loops` (0 = infinite), `duration` (ms), `fadein` (ms), `onComplete` (listener)
```lua
audio.play( laserSound, { channel=1, loops=0 } )
```

### audio.reserveChannels( channels )
Reserves lower-numbered channels so they won't be auto-assigned.

### audio.resume( [channel] )
Resumes playback on a paused channel (or all channels).

### audio.rewind( [audioHandle | options] )
Rewinds audio to beginning on a channel or audio handle.

### audio.seek( time [, audioHandle] [, options] )
Seeks to a time position on a channel or audio handle.

### audio.setMaxVolume( volume, options )
Clamps maximum volume for a channel.

### audio.setMinVolume( volume, options )
Clamps minimum volume for a channel.

### audio.setVolume( volume [, options] )
Sets volume for a channel or master. Volume is persistent.

### audio.stop( [channel] )
Stops playback on a channel (or all channels). Returns number stopped.

### audio.stopWithDelay( duration [, options] )
Stops a playing sound after a specified delay.

### audio.getVolume( [options] )
Gets volume for a specific channel. If no options, returns master volume.

---

## Usage Example
```lua
-- Load and play background music
local bgMusic = audio.loadStream( "background.mp3" )
audio.play( bgMusic, { channel=1, loops=-1 } )

-- Load and play sound effect (can play on multiple channels simultaneously)
local laserSound = audio.loadSound( "laser.wav" )
audio.play( laserSound, { channel=audio.findFreeChannel() } )
```
