# composer.* API Reference

## Overview
Composer is the official scene (screen) creation and management library. It provides an easy way to create and transition between individual scenes.

## Properties

### composer.isDebug
Toggles debug mode. Prints useful debugging info to the console. Default is `false`.

### composer.recycleAutomatically
If `true` (default), the least recently used scene will be automatically recycled on low memory warnings.

### composer.recycleOnLowMemory
If `true` (default), Composer automatically recycles scenes on low memory warnings.

### composer.recycleOnSceneChange
If `true`, the scene's `self.view` display group is removed when changing scenes. Default is `false`.

### composer.stage
Returns a reference to the top-level Composer display group which all scene views are inserted into.

---

## Functions

### composer.getScene( sceneName )
Returns the specified scene object. Returns `nil` if it doesn't exist.
```lua
local scene = composer.getScene( "titleScene" )
```

### composer.getSceneName( sceneType )
Returns the current, previous, or overlay scene name.
- `sceneType`: `"current"`, `"previous"`, or `"overlay"`

```lua
local prev = composer.getSceneName( "previous" )
```

### composer.getVariable( variableName )
Retrieves a variable previously set via `composer.setVariable()`.
```lua
local money = composer.getVariable( "money" )
```

### composer.gotoScene( sceneName [, options] )
Transitions to a specific scene.
- `options`: `effect` (string), `time` (ms), `params` (table)
- Effects: `"fade"`, `"crossFade"`, `"zoomOutIn"`, `"flip"`, `"fromRight"`, `"fromLeft"`, `"fromTop"`, `"fromBottom"`, `"slideLeft"`, `"slideRight"`, `"slideDown"`, `"slideUp"`, and more.

```lua
composer.gotoScene( "results", {
    effect = "fade",
    time = 800,
    params = { score = 200 }
} )
```

### composer.hideOverlay( [recycleOnly] [, effect] [, time] )
Hides/removes the current overlay scene.

### composer.loadScene( sceneName [, doNotLoadView] [, params] )
Pre-loads a scene without transitioning to it.

### composer.newScene()
Creates a new scene object.

### composer.removeHidden( [shouldRecycle] )
Removes (or recycles) all scenes except the currently active one.

### composer.removeScene( sceneName [, shouldRecycle] )
Removes (or recycles) a specific scene.

### composer.setVariable( variableName, value )
Sets a variable within the Composer module accessible from any scene.

### composer.showOverlay( sceneName [, options] )
Loads an overlay scene above the current scene.
- Options: `isModal`, `effect`, `time`, `params`

---

## Scene Template
```lua
local composer = require( "composer" )
local scene = composer.newScene()

function scene:create( event )
    local sceneGroup = self.view
end

function scene:show( event )
    local sceneGroup = self.view
    local phase = event.phase
    if ( phase == "will" ) then
    elseif ( phase == "did" ) then
    end
end

function scene:hide( event )
    local sceneGroup = self.view
    local phase = event.phase
    if ( phase == "will" ) then
    elseif ( phase == "did" ) then
    end
end

function scene:destroy( event )
    local sceneGroup = self.view
end

scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )
scene:addEventListener( "hide", scene )
scene:addEventListener( "destroy", scene )
return scene
```
