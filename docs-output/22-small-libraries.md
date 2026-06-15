# Additional Libraries

## easing.*
The easing library provides predefined easing functions for use with `transition.to()` and `transition.from()`.

### Easing Functions
- `easing.linear`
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

---

## lfs.* (Lua File System)
Requires: `local lfs = require( "lfs" )`

Provides platform-independent directory iteration.

- `lfs.attributes( filepath )` - Returns table of file attributes
- `lfs.chdir( path )` - Changes current directory
- `lfs.currentdir()` - Returns current directory path
- `lfs.dir( path )` - Returns iterator over directory entries
- `lfs.mkdir( path )` - Creates a directory
- `lfs.rmdir( path )` - Removes a directory
- `lfs.touch( path [, atime [, mtime]] )` - Sets modification/access times

---

## sqlite3.*
Requires: `local sqlite3 = require( "sqlite3" )`

### sqlite3.open( filename [, baseDir] )
Opens a SQLite database. Returns database object.

```lua
local db = sqlite3.open( "data.db" )
db:exec( "CREATE TABLE IF NOT EXISTS items (id INTEGER PRIMARY KEY, name TEXT)" )
db:exec( "INSERT INTO items VALUES (NULL, 'Hello')" )
for row in db:nrows( "SELECT * FROM items" ) do
    print( row.name )
end
db:close()
```

### Database Methods
- `db:exec( sql )` - Executes SQL statement
- `db:nrows( sql )` - Iterator returning named rows
- `db:rows( sql )` - Iterator returning indexed rows
- `db:urows( sql )` - Iterator returning single values
- `db:prepare( sql )` - Prepares a compiled statement
- `db:close()` - Closes the database

---

## socket.*
Requires: `local socket = require( "socket" )`

### socket.connect( address, port )
Creates a TCP connection.
```lua
local client = socket.connect( "example.com", 80 )
client:send( "GET / HTTP/1.0\r\n\r\n" )
local response = client:receive( "*a" )
print( response )
client:close()
```

### socket.bind( address, port )
Creates a TCP server socket.

### socket.dns.toip( hostname )
Resolves a hostname to an IP address.

---

## package.*
Standard Lua library for module loading.

### package.path
The search path for `require()`.

### package.cpath
The search path for C modules.

### package.loaded
Table of loaded modules.

### package.preload
Table of preload functions.

### package.seeall( module )
Sets a `__index` metamethod on module's table pointing to `_G`.

---

## ads.*
Requires: `local ads = require( "ads" )`

Interface for advertising providers (now uses plugins).

- `ads.init( providerName, adUnitID [, listener] )` - Initialize ads
- `ads.show( placement [, options] )` - Show an ad
- `ads.hide()` - Hide the current ad
- `ads.isLoaded()` - Check if ad is loaded
- `ads.setAdListener( listener )` - Set ad event listener

---

## facebook.*
Requires: `local facebook = require( "facebook" )`

- `facebook.login( appId, listener [, permissions] )` - Login with Facebook
- `facebook.logout()` - Logout from Facebook
- `facebook.request( path, httpMethod, listener [, params] )` - Make Graph API request
- `facebook.showDialog( options )` - Show Facebook dialog

---

## gameNetwork.*
Requires: `local gameNetwork = require( "gameNetwork" )`

Provides access to platform-specific game network services (Game Center on iOS).

- `gameNetwork.init( providerName, listener )` - Initialize
- `gameNetwork.request( command, ... )` - Make game network request
- `gameNetwork.show( command, ... )` - Show leaderboards/achievements

---

## licensing.*
Requires: `local licensing = require( "licensing" )`

Google Play licensing verification.

### licensing.init( providerName )
Initializes licensing. Currently only `"google"`. Returns `true` if successful.

### licensing.verify( listener )
Starts licensing verification.
- `listener` receives: `event.provider`, `event.isVerified`, `event.isError`, `event.errorType`, `event.response`, `event.expiration`

```lua
licensing.init( "google" )
licensing.verify( function(event)
    if event.isVerified then print( "Valid license!" ) end
end )
```

---

## store.* (Legacy Apple IAP)
See `19-store-api.md` for full documentation.
