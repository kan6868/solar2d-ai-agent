# io.* API Reference

## Overview
Standard Lua I/O library for file operations.

## Functions

### io.close( [file] )
Closes a file. Defaults to the default output file.

### io.flush()
Saves any buffered output to the default output file.

### io.input( [file] )
Sets/gets the default input file.

### io.lines( [filename [, ...]] )
Opens a file and returns an iterator that returns lines.
```lua
for line in io.lines( "data.txt" ) do
    print( line )
end
```

### io.open( filename [, mode] )
Opens a file. Returns file handle + error message.
- Modes: `"r"` (read), `"w"` (write), `"a"` (append), `"r+"` (read/write), `"w+"` (write/read), `"a+"` (append/read)
- Add `"b"` for binary mode

```lua
local file, err = io.open( "data.txt", "r" )
if file then
    local contents = file:read( "*a" )
    file:close()
end
```

### io.output( [file] )
Sets/gets the default output file.

### io.popen( prog [, mode] )
Opens a process/program for reading or writing (not available on all platforms).

### io.read( ... )
Reads from the default input file.

### io.stderr
Standard error file handle.

### io.stdin
Standard input file handle.

### io.stdout
Standard output file handle.

### io.tmpfile()
Returns a temporary file handle opened in update mode.

### io.type( obj )
Returns `"file"`, `"closed file"`, or `nil`.

### io.write( ... )
Writes values to the default output file.

---

## File Handle Methods

### file:read( ... )
Reads from file. Formats: `"*n"` (number), `"*a"` (all), `"*l"` (line, default), `n` (n characters).

### file:write( ... )
Writes values to file.

### file:lines()
Returns an iterator over file lines.

### file:flush()
Saves buffered data.

### file:seek( [whence] [, offset] )
Gets/sets file position. `whence`: `"set"`, `"cur"`, `"end"`.

### file:setvbuf( mode [, size] )
Sets buffering mode: `"no"`, `"full"`, `"line"`.

### file:close()
Closes the file handle.
