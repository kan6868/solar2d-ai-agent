# json.* API Reference

Requires: `local json = require( "json" )`

## Functions

### json.decode( string )
Converts a JSON string to a Lua table.
```lua
local t = json.decode( '{"name":"John","age":30}' )
print( t.name )  -- "John"
```

### json.encode( table )
Converts a Lua table to a JSON string.
```lua
local t = { name = "John", age = 30 }
local str = json.encode( t )
-- '{"name":"John","age":30}'
```

### json.prettify( table [, indent] )
Converts a Lua table to a pretty-printed JSON string with indentation.
```lua
print( json.prettify( myTable ) )
print( json.prettify( myTable, "  " ) )
```

### json.decodeFile( filename [, baseDir] )
Decodes JSON from a file and returns a Lua table.

### json.encodeFile( filename, table [, baseDir] )
Encodes a Lua table as JSON and writes it to a file.
