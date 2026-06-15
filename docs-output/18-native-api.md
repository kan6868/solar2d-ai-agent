# native.* API Reference

## Functions

### native.canShowPopup( name )
Checks if a popup type can be shown. Names: `"rateApp"`, `"appStore"`, `"requestAppPermission"`, `"social"`, `"mail"`, `"sms"`.

### native.getFontNames()
Returns an array of available font names on the device.

### native.getProperty( key )
Gets a native property. Keys: `"preferredApplicationLanguage"`, `"preferredContentSize"`.

### native.newFont( name [, size] )
Creates a font object with optional size.

### native.newMapView( x, y, width, height )
Creates a native MapView display object.

### native.newTextBox( options )
Creates a native text box (multi-line, scrollable).
```lua
local textBox = native.newTextBox( 50, 50, 200, 100 )
textBox.text = "Hello"
```

### native.newTextField( options )
Creates a native text input field (single-line).
```lua
local field = native.newTextField( 50, 50, 200, 30 )
field.placeholder = "Enter text..."
```

### native.newVideo( x, y, width, height )
Creates a native video display object.

### native.newWebView( x, y, width, height )
Creates a native web view display object.
```lua
local webView = native.newWebView( 0, 0, display.contentWidth, display.contentHeight )
webView:request( "https://solar2d.com/" )
```

### native.requestExit()
Requests the application to exit. Works on Android, macOS, Windows.

### native.setProperty( key, value )
Sets a native property. Keys: `"preferredApplicationLanguage"`, `"preferredContentSize"`, `"windowFocusCaptureEnabled"`, `"windowTitle"`, `"mouseCursor"`.

### native.showAlert( title, message [, buttons] [, listener] )
Shows a native alert dialog.
```lua
local alert = native.showAlert( "Title", "Message", { "OK", "Cancel" }, function(event)
    print( "Pressed: " .. event.index )
end )
```

### native.showPopup( name [, options] )
Shows a native popup. Names: `"rateApp"`, `"appStore"`, `"requestAppPermission"`, `"social"`, `"mail"`, `"sms"`.

### native.cancelAlert( alertHandle )
Dismisses a currently shown alert dialog.

---

## Constants

### native.systemFont
The system font name string.

### native.systemFontBold
The bold system font name string.

---

## WebView Methods
- `webView:request( url )` - Load a URL
- `webView:stop()` - Stop loading
- `webView:reload()` - Reload current page
- `webView:back()` - Go back
- `webView:forward()` - Go forward
- `webView:deleteCookies()` - Delete cookies
- `webView:setShowLocation( boolean )` - Show/hide URL bar

## TextField Properties
- `text`, `placeholder`, `font`, `size`, `align`
- `isSecure`, `inputType`, `hasBackground`
- `setTextColor()`, `setSelection()`, `getSelection()`
- `autocorrectionType`, `spellCheckingType`, `clearButtonMode`
- `isFontSizeScaled`, `resizeFontToFitHeight`, `resizeHeightToFitFont`

## TextBox Properties
- `text`, `placeholder`, `font`, `size`, `align`
- `isEditable`, `hasBackground`
- `setTextColor()`, `setSelection()`, `getSelection()`
- `isFontSizeScaled`
