# Type Reference

## DisplayObject (base type for all display objects)

### Properties
- `x`, `y` - Position in content coordinates
- `xScale`, `yScale` - Scale factor
- `rotation` - Rotation in degrees
- `width`, `height` - Width/height (not always writeable)
- `contentWidth`, `contentHeight` - Original content dimensions
- `anchorX`, `anchorY` - Anchor point (0-1, default 0.5)
- `alpha` - Opacity (0-1)
- `isVisible` - Visibility boolean
- `blendMode` - Blend mode string
- `parent` - Parent group reference
- `maskX`, `maskY`, `maskScaleX`, `maskScaleY`, `maskRotation` - Mask transform properties
- `contentBounds` - Bounds table `{ xMin, xMax, yMin, yMax }`

### Methods
- `object:removeSelf()` - Remove from parent and release
- `object:translate( dx, dy )` - Move by offset
- `object:rotate( degrees )` - Rotate by angle
- `object:scale( sx, sy )` - Scale by factor
- `object:setMask( mask )` - Apply a mask
- `object:toBack()` - Move to back of parent group
- `object:toFront()` - Move to front of parent group
- `object:localToContent( x, y )` - Convert local to content coords
- `object:contentToLocal( x, y )` - Convert content to local coords

---

## ShapeObject (extends DisplayObject)
Vector shape types: rect, roundedRect, circle, polygon, line.

### Properties
- `fill` - Paint object for fill
- `stroke` - Paint object for stroke
- `strokeWidth` - Stroke width
- `path` - Path object reference

### Methods
- `object:setFillColor( r, g, b [, a] )` - Set fill color
- `object:setStrokeColor( r, g, b [, a] )` - Set stroke color
- `object:setFillVertexColor( index, r, g, b [, a] )` - Set vertex fill color
- `object:setStrokeVertexColor( index, r, g, b [, a] )` - Set vertex stroke color

---

## GroupObject (extends DisplayObject)
Container for multiple display objects.

### Properties
- `numChildren` - Number of child objects
- `anchorChildren` - Boolean, whether children anchor as a group

### Methods
- `group:insert( object [, index] )` - Insert a child object
- `group:remove( objectOrIndex )` - Remove a child

---

## TextObject (extends DisplayObject)
Created with `display.newText()`.

### Properties
- `text` - String content
- `font` - Font name
- `size` - Font size

---

## SpriteObject (extends DisplayObject)
Animated sprite from an image sheet.

### Properties
- `frame` - Current frame number
- `numFrames` - Total frames
- `isPlaying` - Boolean
- `timeScale` - Animation speed multiplier
- `sequence` - Current sequence name
- `useFrameForAnchors` - Use frame bounds for anchor (boolean)

### Methods
- `sprite:play()` - Start/continue animation
- `sprite:pause()` - Pause animation
- `sprite:setFrame( frame )` - Set to specific frame
- `sprite:setSequence( name )` - Switch animation sequence

---

## SnapshotObject (extends DisplayObject)
Off-screen render target.

### Properties
- `canvas` - Canvas group to draw to
- `canvasMode` - `"record"` or `"discard"`
- `clearColor` - Clear color table
- `textureFilter` - Texture filter
- `textureWrapX`, `textureWrapY` - Texture wrap mode
- `group` - The snapshot's internal group

### Methods
- `snapshot:invalidate()` - Mark for re-render

---

## Paint
Fill/stroke color configuration.

### Properties
- `r`, `g`, `b`, `a` - Color components (0-1)
- `blendMode` - Blend mode
- `blendEquation` - Blend equation
- `effect` - Shader effect filter

---

## Body (Physics Body)

### Properties
- `bodyType` - `"static"`, `"dynamic"`, or `"kinematic"`
- `mass` - Body mass
- `isSensor` - Boolean (detects collisions without physical response)
- `isBullet` - Boolean (continuous collision detection)
- `isFixedRotation` - Boolean
- `isAwake` - Boolean
- `isSleepingAllowed` - Boolean
- `isBodyActive` - Boolean
- `angularDamping` - Angular damping value
- `linearDamping` - Linear damping value
- `angularVelocity` - Angular velocity
- `gravityScale` - Gravity multiplier
- `getInertia()` - Returns rotational inertia

### Methods
- `body:applyForce( fx, fy [, x, y] )` - Apply force at point
- `body:applyLinearImpulse( ix, iy [, x, y] )` - Apply linear impulse
- `body:applyAngularImpulse( impulse )` - Apply angular impulse
- `body:applyTorque( torque )` - Apply torque
- `body:setLinearVelocity( vx, vy )` - Set linear velocity
- `body:getLinearVelocity()` - Returns vx, vy
- `body:resetMassData()` - Recalculate mass from fixtures
- `body:getMassLocalCenter()` - Returns lx, ly
- `body:getMassWorldCenter()` - Returns wx, wy
- `body:getWorldVector( localX, localY )` - Convert to world vector
- `body:getLinearVelocityFromLocalPoint( x, y )`

---

## Joint (Physics Joint)

### Common Properties
- `isActive` - Boolean
- `isCollideConnected` - Boolean
- `isLimitEnabled` - Boolean
- `isMotorEnabled` - Boolean
- `motorSpeed` - Motor speed
- `motorForce` / `motorTorque` - Motor force/torque
- `maxForce` / `maxTorque` / `maxMotorForce` / `maxMotorTorque` - Limits
- `length` / `length1` / `length2` - Rope/pulley lengths
- `jointAngle` / `jointSpeed` / `jointTranslation` - Joint state
- `ratio` - Pulley ratio
- `referenceAngle` - Reference angle
- `springFrequency`, `springDampingRatio` - Spring parameters
- `frequency`, `dampingRatio` - Frequency/damping
- `limitState` - Limit state string

### Methods
- `joint:removeSelf()` - Destroy the joint
- `joint:getAnchorA()` / `joint:getAnchorB()` - Get anchor positions
- `joint:getLocalAnchorA()` / `joint:getLocalAnchorB()` - Get local anchors
- `joint:getLocalAxisA()` - Get local axis
- `joint:getReactionForce()` / `joint:getReactionTorque()` - Get reaction
- `joint:getLimits()` / `joint:setLimits( lower, upper )` - Limit control
- `joint:getRotationLimits()` / `joint:setRotationLimits( lower, upper )`
- `joint:getTarget()` / `joint:setTarget( x, y )` - Mouse joint target
- `joint:getGroundAnchorA()` / `joint:getGroundAnchorB()`

---

## ParticleSystem (LiquidFun)

### Properties
- `particleCount` - Number of particles
- `particleRadius` - Physical particle radius
- `imageRadius` - Render particle radius
- `particleMass` - Average mass
- `particleDensity` - Density
- `particleDamping` - Damping
- `particleGravityScale` - Gravity scale
- `particleMaxCount` - Maximum particle count
- `particleDestructionByAge` - Auto-destroy by age
- `particlePaused` - Boolean
- `particleStrictContactCheck` - Boolean

### Methods
- `ps:createParticle( params )` - Create a single particle
- `ps:createGroup( params )` - Create a group of particles
- `ps:destroyParticles( flags )` - Destroy particles
- `ps:applyForce( fx, fy )` - Apply force to all particles
- `ps:applyLinearImpulse( ix, iy )` - Apply impulse to all particles
- `ps:queryRegion( ... )` - Query particles in region
- `ps:rayCast( ... )` - Cast ray against particles

---

## TextField (Native)

### Properties
- `text` - Text content
- `placeholder` - Placeholder text
- `font`, `size` - Font configuration
- `align` - Text alignment: `"left"`, `"center"`, `"right"`
- `isSecure` - Password mode
- `hasBackground` - Show background
- `inputType` - `"default"`, `"number"`, `"decimal"`, `"email"`, `"url"`, `"phone"`
- `clearButtonMode` - Clear button: `"never"`, `"whileEditing"`, `"unlessEditing"`, `"always"`
- `autocorrectionType`, `spellCheckingType`
- `setTextColor( r, g, b [, a] )`
- `setSelection( startPos, endPos )`
- `getSelection()` - Returns startPos, endPos
- `isFontSizeScaled`, `resizeFontToFitHeight`, `resizeHeightToFitFont`

---

## TextBox (Native, Multi-line)

### Properties
- `text`, `placeholder`, `font`, `size`, `align`
- `isEditable` - Boolean
- `hasBackground` - Boolean
- `setTextColor( r, g, b [, a] )`
- `setSelection( startPos, endPos )`
- `getSelection()` - Returns startPos, endPos
- `isFontSizeScaled`

---

## Map (Native MapView)

### Methods
- `map:setCenter( latitude, longitude [, animated] )`
- `map:setRegion( latitude, longitude, latitudeSpan, longitudeSpan [, animated] )`
- `map:addMarker( options )` - Add a map marker
- `map:removeMarker( marker )` - Remove a marker
- `map:removeAllMarkers()` - Clear all markers
- `map:requestLocation( handler )` - Request current location
- `map:getUserLocation()` - Returns latitude, longitude, altitude, accuracy
- `map:getAddressLocation( address )` - Geocode address
- `map:nearestAddress( latitude, longitude, handler )` - Reverse geocode
- `map:isLocationVisible( latitude, longitude )` - Check if location is visible
- `map.isScrollEnabled` / `map.isZoomEnabled` / `map.mapType` - Property configuration

---

## InputDevice

### Properties
- `descriptor` - Unique device descriptor
- `displayName` - Human-readable name
- `connection` - `"wired"`, `"wireless"`, `"unknown"`, `"builtIn"`, `"remote"`
- `isConnected` - Boolean
- `isRemotePagingEnabled` - Boolean (Apple TV remote)
- `MFPermanentID` - Permanent device ID string

### Methods
- `device:hasAxis( axisName )` - Check for specific axis
- `device:getAxes()` - Returns array of InputAxis objects

---

## WebView (Native)

### Methods
- `webView:request( url )` - Load URL
- `webView:stop()` - Stop loading
- `webView:reload()` - Reload page
- `webView:back()` / `webView:forward()` - Navigation
- `webView:deleteCookies()` - Clear cookies
- `webView:setShowLocation( boolean )` - Show/hide URL bar
- `webView:setShowActivityIndicator( boolean )` - Show/hide loading indicator

### Properties
- `bounces` - Boolean for bounce effect
- `hasBackground` - Boolean
- `isLoading` - Boolean
- `isScrollDecelerationEnabled` - Boolean

---

## Video (Native)

### Methods
- `video:load( path [, baseDir] )` - Load video
- `video:play()` - Start playback
- `video:pause()` - Pause
- `video:seek( time )` - Seek to position
- `video:setMask( mask )` - Apply mask

### Properties
- `currentTime` - Current playback position
- `totalTime` - Video duration

---

## PhysicsContact
Contact information from collision events.

### Properties
- `isTouching` - Boolean (read-only)
- `bounce` - Bounce factor (read/write)
- `friction` - Friction factor (read/write)
- `tangentSpeed` - Tangential speed (read/write)

---

## EmitterObject (Particle Emitter)

### Properties
- `startColor` / `endColor` - Color tables
- `startColorVariance` / `endColorVariance`
- `startParticleSize` / `endParticleSize`
- `particleLifetime`
- `maxParticles`
- `duration` (-1 for infinite)
- `sourcePosition`
- `angle` / `angleVariance`
- `speed` / `speedVariance`
- `gravity` / `radialAcceleration`
- `blendMode`
- `emissionRate`
- `textureFilename`

### Methods
- `emitter:start()` - Start emitting
- `emitter:stop()` - Stop emitting
- `emitter:pause()` / `emitter:resume()`

---

## TextureResource

### Types
- `TextureResourceBitmap` - Image-based texture
- `TextureResourceCanvas` - Render target texture
- `TextureResourceExternal` - External (plugin-provided) texture

### Common Properties
- `width`, `height` - Texture dimensions
- `filename` - Source file
- `baseDir` - Base directory

---

## Runtime (EventDispatcher)
The global event dispatcher. Used for adding system-level event listeners.

### Methods
- `Runtime:addEventListener( eventName, listener )` - Listen for events
- `Runtime:removeEventListener( eventName, listener )` - Stop listening
- `Runtime:dispatchEvent( event )` - Dispatch a custom event

---

## EventDispatcher
Used for custom event systems.

### Methods
- `dispatcher:addEventListener( eventName, listener )`
- `dispatcher:removeEventListener( eventName, listener )`
- `dispatcher:dispatchEvent( event )`
