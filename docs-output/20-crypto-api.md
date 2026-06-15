# crypto.* API Reference

Requires: `local crypto = require( "crypto" )`

## Constants (Algorithms)

- `crypto.md4` - MD4 algorithm
- `crypto.md5` - MD5 algorithm
- `crypto.sha1` - SHA-1 algorithm
- `crypto.sha224` - SHA-224 algorithm
- `crypto.sha256` - SHA-256 algorithm
- `crypto.sha384` - SHA-384 algorithm
- `crypto.sha512` - SHA-512 algorithm

## Functions

### crypto.digest( algorithm, data [, raw] )
Generates a message digest (hash) of the input string.
- `algorithm` - One of the crypto algorithm constants
- `data` - Input string
- `raw` - If `true`, returns binary; if `false` (default), returns hex string

```lua
local hash = crypto.digest( crypto.sha256, "test" )
print( hash )  -- hex string
```

### crypto.hmac( algorithm, data, key [, raw] )
Computes HMAC (Keyed-Hashing for Message Authentication Code).
- `algorithm` - Algorithm constant
- `data` - Input string
- `key` - Secret key string
- `raw` - If `true`, returns binary; if `false` (default), returns hex string

```lua
local hash = crypto.hmac( crypto.md5, "test", "key" )
print( hash )
```
