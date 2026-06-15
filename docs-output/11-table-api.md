# table.* API Reference

## Functions

### table.concat( table [, sep [, i [, j] ] ] )
Returns a string concatenating elements of a table.
```lua
local t = { "a", "b", "c" }
print( table.concat( t, ", " ) )  -- "a, b, c"
```

### table.insert( table, [pos,] value )
Inserts a value at position `pos`.
```lua
table.insert( myTable, "newItem" )
table.insert( myTable, 1, "first" )
```

### table.maxn( table )
Returns the largest positive numeric index (deprecated in Lua 5.2+, use `#` operator instead).

### table.remove( table [, pos] )
Removes and returns the element at position `pos`.
```lua
local last = table.remove( myTable )
local first = table.remove( myTable, 1 )
```

### table.sort( table [, comp] )
Sorts a table in place. Optional comparator function.
```lua
table.sort( numbers )
table.sort( names, function(a,b) return a:upper() < b:upper() end )
```
