---
name: solar2d-types-fetch
description: "Fetches Solar2D (Corona SDK) type reference documentation. Use when working with display object properties, physics bodies, joints, particles, native controls, texture resources, or any engine type. Covers all 57 type references."
---

# Solar2D Type Reference

Source: `E:\corona-docs-master\docs-output\24-types.md`

## Display Objects (Core)

| Type | Key Properties & Methods |
|------|------------------------|
| DisplayObject | x, y, xScale, yScale, rotation, width, height, alpha, anchorX, anchorY, isVisible, blendMode, parent. Methods: removeSelf, translate, rotate, scale, setMask, toBack, toFront, localToContent |
| ShapeObject | Fill, stroke, strokeWidth, path. Methods: setFillColor, setStrokeColor, setFillVertexColor, setStrokeVertexColor |
| GroupObject | numChildren, anchorChildren. Methods: insert, remove |
| TextObject | text, font, size |
| SnapshotObject | canvas, canvasMode, clearColor, textureFilter, textureWrapX, textureWrapY. Method: invalidate |
| SpriteObject | frame, numFrames, isPlaying, timeScale, sequence. Methods: play, pause, setFrame, setSequence |

## Physics Types

| Type | Key Properties & Methods |
|------|------------------------|
| Body | bodyType, mass, isSensor, isBullet, isFixedRotation, angularVelocity, linearDamping, angularDamping, gravityScale. Methods: applyForce, applyLinearImpulse, applyAngularImpulse, applyTorque, setLinearVelocity, getLinearVelocity, resetMassData |
| Joint (common) | isActive, isCollideConnected, isLimitEnabled, isMotorEnabled, motorSpeed, motorForce, maxForce. Methods: removeSelf, getAnchorA, getAnchorB, getReactionForce, getReactionTorque, getLimits, setLimits |
| ParticleSystem | particleCount, particleRadius, particleMaxCount, particleDensity, particleDamping, particleGravityScale, particleDestructionByAge. Methods: createParticle, createGroup, destroyParticles, applyForce, applyLinearImpulse, queryRegion, rayCast |
| PhysicsContact | isTouching, bounce, friction, tangentSpeed |
| EmitterObject | startColor, endColor, particleLifetime, maxParticles, duration, sourcePosition, angle, speed, gravity, blendMode, emissionRate. Methods: start, stop, pause, resume |

## Native Controls

| Type | Key Properties & Methods |
|------|------------------------|
| TextField | text, placeholder, font, size, align, isSecure, hasBackground, inputType, clearButtonMode. Methods: setTextColor, setSelection, getSelection |
| TextBox | text, placeholder, font, size, align, isEditable, hasBackground. Methods: setTextColor, setSelection, getSelection |
| Map | Methods: setCenter, setRegion, addMarker, removeMarker, removeAllMarkers, requestLocation, getUserLocation, getAddressLocation, nearestAddress, isLocationVisible. Properties: isScrollEnabled, isZoomEnabled, mapType |
| WebView | Methods: request, stop, reload, back, forward, deleteCookies, setShowLocation. Properties: bounces, hasBackground, isLoading, isScrollDecelerationEnabled |
| Video | Methods: load, play, pause, seek, setMask. Properties: currentTime, totalTime |

## Input Device

| Type | Key Properties & Methods |
|------|------------------------|
| InputDevice | descriptor, displayName, connection, isConnected, MFPermanentID. Methods: hasAxis, getAxes |

## Paint & Textures

| Type | Description |
|------|-------------|
| Paint | Fill/stroke color: r, g, b, a, blendMode, blendEquation, effect |
| TextureResource | Base texture (width, height) |
| TextureResourceBitmap | Image-based texture (filename, baseDir) |
| TextureResourceCanvas | Render target texture |
| TextureResourceExternal | Plugin-provided texture |

## System Types

| Type | Methods |
|------|---------|
| Runtime | addEventListener, removeEventListener, dispatchEvent |
| EventDispatcher | addEventListener, removeEventListener, dispatchEvent |

## Usage

When you need type/class reference:

1. Identify the type (e.g., `DisplayObject`, `Body`, `TextField`)
2. Find the matching entry in the tables above
3. Read full property descriptions and method signatures from `docs-output/24-types.md`
4. For physics-related types, also check `docs-output/03-physics-api.md` for detailed API usage
