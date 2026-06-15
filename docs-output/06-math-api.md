# math.* API Reference

## Constants

### math.huge
A value larger than or equal to any other numerical value (infinity).

### math.pi
The constant pi (~3.1415926535898).

### math.inf
Returns a value larger than or equal to any other numerical value.

---

## Functions

### math.abs( x )
Returns the absolute value of `x`.

### math.acos( x )
Returns the arc cosine of `x` in radians. Range: [0, pi].

### math.asin( x )
Returns the arc sine of `x` in radians. Range: [-pi/2, pi/2].

### math.atan( x )
Returns the arc tangent of `x` in radians. Range: [-pi/2, pi/2].

### math.atan2( y, x )
Returns the arc tangent of `y/x` using signs to find quadrant. Range: [-pi, +pi].

### math.ceil( x )
Returns the smallest integer greater than or equal to `x`.

### math.cos( x )
Returns the cosine of `x` (in radians). Range: [-1, 1].

### math.cosh( x )
Returns the hyperbolic cosine of `x`.

### math.deg( x )
Converts radians to degrees.

### math.exp( x )
Returns `e^x`.

### math.floor( x )
Returns the largest integer less than or equal to `x`.

### math.fmod( x, y )
Returns the remainder of `x / y` (rounds toward zero).

### math.frexp( x )
Splits `x` into normalized fraction `m` and exponent `e` such that `x = m * 2^e`.

### math.ldexp( m, e )
Returns `m * 2^e`.

### math.log( x )
Returns the natural logarithm of `x`.

### math.log10( x )
Returns the base-10 logarithm of `x`.

### math.max( x, ... )
Returns the maximum value among its arguments.

### math.min( x, ... )
Returns the minimum value among its arguments.

### math.modf( x )
Returns the integral and fractional parts of `x`.

### math.pow( x, y )
Returns `x^y`. Equivalent to `x^y`.

### math.rad( x )
Converts degrees to radians.

### math.random( [m [, n]] )
Returns a pseudo-random number.
- No args: uniform real in [0,1)
- One arg m: integer in [1, m]
- Two args m, n: integer in [m, n]

### math.randomseed( seed )
Sets the seed for the random number generator.
```lua
math.randomseed( os.time() )
```

### math.round( x )
Rounds to the nearest integer (0.5 rounds up).

### math.sin( x )
Returns the sine of `x` (in radians). Range: [-1, 1].

### math.sinh( x )
Returns the hyperbolic sine of `x`.

### math.sqrt( x )
Returns the square root of `x`.

### math.tan( x )
Returns the tangent of `x` (in radians).

### math.tanh( x )
Returns the hyperbolic tangent of `x`.
