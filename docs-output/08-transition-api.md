# transition.* API Reference

## Overview
The transition library provides animation and tweening capabilities for display objects, allowing smooth property changes over time.

## Functions

### transition.to( target, params )
Animates a display object's properties to target values.
- `target` - The display object to animate
- `params` - Table with:
  - Properties to animate: `x`, `y`, `alpha`, `rotation`, `xScale`, `yScale`, `width`, `height`, etc.
  - `time` - Duration in milliseconds (default 500)
  - `delay` - Delay before animation starts (ms)
  - `transition` - Easing function name or `easing.inOutCubic` etc.
  - `onStart`, `onComplete` - Listener functions
  - `iterations` - Number of repetitions
  - `tag` - String tag for managing groups of transitions

```lua
transition.to( myObject, { time=1000, x=200, y=300, alpha=0.5, transition=easing.inOutQuad } )
```

### transition.from( target, params )
Animates FROM the specified values to the object's current values.
```lua
transition.from( myObject, { time=500, alpha=0, x=100 } )
```

### transition.blink( target, params )
Makes a display object blink (alternate between visible and invisible).
```lua
transition.blink( myObject, { time=200, count=3 } )
```

### transition.cancel( tagOrObject )
Cancels one or more transitions.
```lua
transition.cancel( "myTag" )  -- Cancel by tag
transition.cancel( myObject ) -- Cancel all transitions on object
```

### transition.dissolve( target, params )
Creates a dissolve transition effect.

### transition.fadeIn( target, params )
Fades in a display object (alpha 0 to current).
```lua
transition.fadeIn( myObject, { time=500 } )
```

### transition.fadeOut( target, params )
Fades out a display object (current alpha to 0).
```lua
transition.fadeOut( myObject, { time=500 } )
```

### transition.moveBy( target, params )
Moves a display object by a relative offset.
```lua
transition.moveBy( myObject, { x=50, y=-30, time=500 } )
```

### transition.moveTo( target, params )
Moves a display object to an absolute position.
```lua
transition.moveTo( myObject, { x=200, y=300, time=500 } )
```

### transition.pause( tagOrObject )
Pauses transitions by tag or object.

### transition.resume( tagOrObject )
Resumes paused transitions by tag or object.

### transition.scaleBy( target, params )
Scales a display object by a relative factor.
```lua
transition.scaleBy( myObject, { xScale=0.5, yScale=0.5, time=500 } )
```

### transition.scaleTo( target, params )
Scales a display object to an absolute scale.
```lua
transition.scaleTo( myObject, { xScale=2, yScale=2, time=500 } )
```

---

## Easing Functions
Use with the `transition` parameter:

- `easing.inQuad`, `easing.outQuad`, `easing.inOutQuad`
- `easing.inCubic`, `easing.outCubic`, `easing.inOutCubic`
- `easing.inQuart`, `easing.outQuart`, `easing.inOutQuart`
- `easing.inQuint`, `easing.outQuint`, `easing.inOutQuint`
- `easing.inSine`, `easing.outSine`, `easing.inOutSine`
- `easing.inExpo`, `easing.outExpo`, `easing.inOutExpo`
- `easing.inCirc`, `easing.outCirc`, `easing.inOutCirc`
- `easing.inElastic`, `easing.outElastic`, `easing.inOutElastic`
- `easing.inBack`, `easing.outBack`, `easing.inOutBack`
- `easing.inBounce`, `easing.outBounce`, `easing.inOutBounce`
- `easing.linear`

## Tagging
```lua
-- Tag multiple transitions
transition.to( obj1, { x=100, tag="myGroup" } )
transition.to( obj2, { y=200, tag="myGroup" } )

-- Control all at once
transition.pause( "myGroup" )
transition.resume( "myGroup" )
transition.cancel( "myGroup" )
```
