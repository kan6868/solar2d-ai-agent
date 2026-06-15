# Global Functions API Reference

Standard Lua global functions available without requiring any library.

## Functions

### assert( v [, message] )
Returns `v` if truthy, otherwise raises an error with optional message.

### collectgarbage( [opt [, arg]] )
Controls garbage collector. Options: `"stop"`, `"restart"`, `"collect"`, `"count"`, `"step"`, `"setpause"`, `"setstepmul"`.

### dofile( [filename] )
Executes a Lua file. Returns results of the executed file.

### error( message [, level] )
Raises an error with the given message. Level controls error location information.

### getmetatable( object )
Returns the metatable of the given object.

### ipairs( t )
Returns an iterator for array-style tables.
```lua
for i, v in ipairs( myArray ) do end
```

### load( ld [, source [, mode [, env] ] ] )
Loads a chunk as a function from a string or function.

### loadfile( filename [, mode [, env] ] )
Loads a Lua file as a function.

### next( table [, index] )
Allows iteration over all fields of a table.

### pairs( t )
Returns an iterator for key-value pairs.
```lua
for key, value in pairs( myTable ) do end
```

### pcall( f, arg1, ... )
Protected call - calls function in protected mode. Returns `true` + results or `false` + error.
```lua
local ok, result = pcall( riskyFunction, arg )
```

### print( ... )
Outputs values to the console.

### rawequal( v1, v2 )
Checks equality without invoking metamethods.

### rawget( table, index )
Gets value without invoking metamethods.

### rawlen( v )
Returns the length without invoking metamethods.

### rawset( table, index, value )
Sets value without invoking metamethods.

### select( index, ... )
If `index` is a number, returns all arguments after that index. If `"#"`, returns total argument count.

### setmetatable( table, metatable )
Sets the metatable of a table. Returns the table.

### tonumber( e [, base] )
Converts value to number. Optional base (2-36).

### tostring( e )
Converts value to string.

### type( v )
Returns the type of a value as a string: `"nil"`, `"number"`, `"string"`, `"boolean"`, `"table"`, `"function"`, `"thread"`, `"userdata"`.

### xpcall( f, msgh [, arg1, ...] )
Similar to `pcall` but with a custom error handler.
