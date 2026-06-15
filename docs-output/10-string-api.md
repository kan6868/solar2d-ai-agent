# string.* API Reference

## Overview
Standard Lua string library functions.

## Functions

### string.byte( s [, i [, j] ] )
Returns the internal numeric codes of characters `s[i]` through `s[j]`.

### string.char( ... )
Returns a string from integer character codes.

### string.dump( function )
Returns a binary representation of a function.

### string.find( s, pattern [, init [, plain] ] )
Looks for the first match of `pattern` in `s`.
```lua
local startPos, endPos = string.find( "hello world", "world" )
```

### string.format( formatstring, ... )
Returns a formatted string (C printf-style).
```lua
local s = string.format( "x = %d, y = %.2f", 10, 3.14159 )
```

### string.gmatch( s, pattern )
Returns an iterator that returns all captures from pattern matches.
```lua
for word in string.gmatch( "hello world", "%a+" ) do
    print( word )
end
```

### string.gsub( s, pattern, repl [, n] )
Returns a copy of `s` with all replacements of `pattern`.
```lua
local result, count = string.gsub( "Hello World", "World", "Lua" )
```

### string.len( s )
Returns the length of the string.

### string.lower( s )
Returns a copy of `s` in lowercase.

### string.match( s, pattern [, init] )
Extracts substrings by matching against `pattern`.
```lua
local year, month, day = string.match( "2024-01-15", "(%d+)-(%d+)-(%d+)" )
```

### string.pack( fmt, v1, v2, ... )
Returns a binary string containing values packed in specified format.

### string.packsize( fmt )
Returns the size of a string resulting from `string.pack` with given format.

### string.rep( s, n [, sep] )
Returns `s` repeated `n` times.

### string.reverse( s )
Returns the reverse of `s`.

### string.sub( s, i [, j] )
Returns the substring of `s` from `i` to `j`.
```lua
local sub = string.sub( "Hello World", 1, 5 )  -- "Hello"
```

### string.unpack( fmt, s [, pos] )
Returns values packed in string `s` at given format.

### string.upper( s )
Returns a copy of `s` in uppercase.
