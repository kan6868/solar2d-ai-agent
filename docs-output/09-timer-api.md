# timer.* API Reference

## Functions

### timer.cancel( id )
Cancels a timer created with `timer.performWithDelay()`.
```lua
local myTimer = timer.performWithDelay( 1000, myFunction, 1 )
timer.cancel( myTimer )
```

### timer.pause( id )
Pauses a timer.
```lua
timer.pause( myTimer )
```

### timer.performWithDelay( delay, listener [, iterations] )
Executes a function after a specified delay.
- `delay` - Time in milliseconds
- `listener` - Function to call
- `iterations` - Number of times to repeat (0 = infinite, default 1)
- Returns a timer object reference

```lua
local function onTimer()
    print( "Timer fired!" )
end

-- Fire once after 2 seconds
local t1 = timer.performWithDelay( 2000, onTimer )

-- Fire every second indefinitely
local t2 = timer.performWithDelay( 1000, onTimer, 0 )

-- Fire 5 times, once per second
timer.performWithDelay( 1000, function() print("hi") end, 5 )
```

### timer.resume( id )
Resumes a paused timer.

---

## Notes
- Timers that repeat infinitely (`iterations=0`) can be cancelled with `timer.cancel()`
- Timer IDs can be used with `timer.pause()` and `timer.resume()`
- Timers are automatically cleaned up when their associated scene is removed
