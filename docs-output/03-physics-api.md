# physics.* API Reference

## Overview
Corona's physics engine is built on Box2D. It simulates physics for display objects with collision detection, joints, and particle systems.

## Properties

### physics.engineVersion
A string representing the Box2D/LiquidFun engine version.

---

## Functions

### physics.addBody( object, [bodyType,] [params] )
Turns a display object into a physical object.
- `bodyType`: `"static"`, `"dynamic"` (default), or `"kinematic"`
- `params`: Table with:
  - `density` (default 1.0)
  - `friction` (default 0.0)
  - `bounce` (default 0.2)
  - `isSensor` (boolean)
  - `radius` (circular body)
  - `shape` (polygon vertices: `{ x1,y1, x2,y2, ... }`)
  - `box` (offset/angled rect: `{ halfWidth, halfHeight, x, y, angle }`)
  - `chain` (edge shape vertices array)
  - `outline` (from `graphics.newOutline()`)
  - `filter` (collision filtering: `{ categoryBits, maskBits, groupIndex }`)

```lua
physics.addBody( ball, { density=1.0, friction=0.3, bounce=0.2, radius=25 } )
physics.addBody( ground, "static", { friction=0.5, bounce=0.3 } )
```

### physics.fromMKS( unitName, value )
Converts from MKS units to Corona units.
- `unitName`: `"length"`, `"velocity"`, `"angularVelocity"`

### physics.getAverageCollisionPositions()
Returns `true` if averaging of collision contact points is enabled.

### physics.getDebugErrorsEnabled()
Returns `true` if extra physics error debugging is enabled.

### physics.getGravity()
Returns `gx, gy` gravity vector in m/s².

### physics.getMKS( key )
Gets MKS value for: `"velocityThreshold"`, `"timeToSleep"`, `"linearSleepTolerance"`, `"angularSleepTolerance"`.

### physics.getReportCollisionsInContentCoordinates()
Returns `true` if collision points are in content coordinates.

### physics.getTimeScale()
Returns the current physics time scale multiplier.

### physics.newJoint( jointType, ... )
Creates a physics joint. Types:
- `"pivot"`, `"distance"`, `"piston"`, `"friction"`, `"weld"`, `"wheel"`, `"pulley"`, `"touch"`, `"rope"`, `"gear"`

```lua
local joint = physics.newJoint( "pivot", bodyA, bodyB, anchorX, anchorY )
```

### physics.newParticleSystem( params )
Creates a LiquidFun particle system.
- `params`: `filename`, `radius`, `maxCount`, `gravityScale`, `density`, `pressureStrength`, `dampingStrength`, `elasticStrength`, `springStrength`, `viscousStrength`, `surfaceTensionPressureStrength`, `surfaceTensionNormalStrength`, `repulsiveStrength`, `powderStrength`, `ejectionStrength`, `staticPressureStrength`, `staticPressureRelaxation`, `staticPressureIterations`, `strictContactCheck`, `colorMixingStrength`, `destroyByAge`, `lifetimeGranularity`, `blendEquation`, `blendMode`

```lua
local ps = physics.newParticleSystem( { filename="particle.png", radius=3 } )
```

### physics.pause()
Pauses the physics engine.

### physics.queryRegion( upperLeftX, upperLeftY, lowerRightX, lowerRightY )
Finds objects intersecting with an axis-aligned box.
```lua
local hits = physics.queryRegion( 10, 40, 100, 160 )
```

### physics.rayCast( fromX, fromY, toX, toY, behavior )
Finds objects colliding with a ray line.
- `behavior`: `"any"`, `"closest"`, `"unsorted"`, `"sorted"`
- Returns array with: `object`, `position.x/y`, `normal.x/y`, `fraction`

```lua
local hits = physics.rayCast( 0, 0, 200, 300, "closest" )
```

### physics.reflectRay( fromX, fromY, hit )
Reflects a ray vector from a rayCast hit result.

### physics.removeBody( object )
Removes a physics body without destroying the display object.

### physics.setAverageCollisionPositions( enabled )
Enables/disables averaging of collision contact points.

### physics.setContinuous( enabled )
Enables/disables continuous collision detection (prevents tunneling).

### physics.setDebugErrorsEnabled( enabled )
Enables/disables extra physics error debugging.

### physics.setDrawMode( mode )
Sets physics debug draw mode: `"debug"`, `"hybrid"`, or `"normal"`.

### physics.setGravity( gx, gy )
Sets the global gravity vector.

### physics.setMKS( key, value )
Sets MKS value for physics simulation parameters.

### physics.setPositionIterations( iterations )
Sets the number of position iterations (default 3).

### physics.setReportCollisionsInContentCoordinates( enabled )
Sets whether collision points are reported in content coordinates.

### physics.setScale( scale )
Sets the physics-to-display scale ratio.

### physics.setTimeScale( scale )
Sets the physics time flow multiplier. Less than 1 = slow motion, greater than 1 = fast motion.

### physics.setTimeStep( fps )
Sets the physics simulation frame rate (default 60).

### physics.setVelocityIterations( iterations )
Sets the number of velocity iterations (default 8).

### physics.start()
Starts the physics engine.

### physics.stop()
Stops the physics engine.

### physics.toMKS( unitName, value )
Converts from Corona units to MKS units.
