# os.* API Reference

## Functions

### os.clock()
Returns CPU time used by the program in seconds.

### os.date( [format [, time]] )
Returns date and time formatted according to the given format.
```lua
local t = os.date( "*t" )  -- Table with year, month, day, hour, min, sec, wday, yday, isdst
local str = os.date( "%c" ) -- Formatted string
local utc = os.date( "!*t" )  -- UTC time
```

### os.difftime( newerTime, olderTime )
Returns the difference in seconds between two times.

### os.execute( cmd )
Passes a string to the OS shell for execution. Does NOT work on devices.

### os.exit( [code] )
Terminates the program. Use `native.requestExit()` instead on mobile platforms.

### os.remove( filename )
Deletes a file. Returns `true` on success, `nil + error message` on failure.
```lua
os.remove( "tempfile.txt" )
```

### os.rename( oldName, newName )
Renames a file. Returns `true` on success, `nil + error` on failure.
```lua
os.rename( "old.txt", "new.txt" )
```

### os.time( [table] )
Returns the current time or a time from a table (with `year`, `month`, `day`, `hour`, `min`, `sec`).
```lua
local now = os.time()
local t = os.time( { year=2024, month=1, day=15 } )
```
