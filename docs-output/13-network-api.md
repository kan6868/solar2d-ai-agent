# network.* API Reference

## Functions

### network.cancel( requestId )
Cancels a network request before it completes.
```lua
local requestId = network.request( ... )
network.cancel( requestId )
```

### network.download( url, method, listener [, params], destFilename [, baseDir] )
Downloads a file from a URL.
- `url` - The URL to download from
- `method` - `"GET"` or `"POST"`
- `listener` - Callback receiving `event`
- `params` - Table with optional `headers` and `body`
- `destFilename` - File name to save to
- `baseDir` - Base directory constant

```lua
local function listener( event )
    if event.isError then print( "Error!" )
    else print( "Downloaded: " .. event.response.filename )
    end
end
network.download( "https://example.com/image.png", "GET", listener, "image.png", system.DocumentsDirectory )
```

### network.request( url, method, listener [, params] )
Performs a network HTTP request.
- `url` - The URL
- `method` - `"GET"`, `"POST"`, `"PUT"`, `"DELETE"`
- `listener` - Callback receiving `event` with:
  - `event.isError`, `event.status`, `event.response` (string/table), `event.headers`, `event.url`
- `params` - Table with:
  - `headers` - Custom HTTP headers
  - `body` - Request body
  - `bodyType` - `"formEncoded"`, `"json"`, or `"binary"`
  - `timeout` - Request timeout in seconds (default 30)
  - `progress` - Boolean to enable upload/download progress events

```lua
local function networkListener( event )
    if event.isError then
        print( "Error: " .. event.response )
    else
        print( "Response: " .. event.response )
        print( "Status: " .. event.status )
    end
end

local headers = { ["Content-Type"] = "application/json" }
local body = '{"key":"value"}'
network.request( "https://api.example.com/data", "POST", networkListener,
    { headers=headers, body=body, bodyType="json" } )
```

### network.setStatusInterval( interval )
Sets the status check interval for network requests.
