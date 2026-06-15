# store.* API Reference (Apple IAP)

Requires: `local store = require( "store" )`

## Overview
Provides in-app purchasing support on iOS/tvOS. For other platforms, use the respective plugins.

## Properties

### store.isActive
Boolean confirming if the store has been properly initialized.

### store.canLoadProducts
Boolean - `true` if the store supports loading products.

### store.canMakePurchases
Boolean - `true` if in-app purchasing is allowed (can be disabled in device settings).

### store.target
Returns the target store: `"apple"`, `"google"`, `"amazon"`, `"windows"`, `"none"`.

---

## Functions

### store.init( listener )
Initializes the Apple IAP library. Required before making other IAP calls.
- `listener` - Handles `storeTransaction` events.

### store.loadProducts( productIdentifiers, productListener )
Loads product information from the App Store.
- `productIdentifiers` - Array of product ID strings
- `productListener` - Receives `productList` event

### store.purchase( productIdentifiers )
Initiates a purchase transaction.
- `productIdentifiers` - String or array of product IDs

### store.finishTransaction( transaction )
Notifies the store that a transaction is complete. Required after every successful transaction.

### store.restore()
Restores previously purchased items (for new devices or after wipe).

---

## Events

### storeTransaction
Properties: `name` ("storeTransaction"), `transaction` (table with `state`, `receipt`, `identifier`, `productIdentifier`, `date`, `isError`, `errorType`, `errorString`)

### productList
Properties: `name` ("productList"), `products` (array of product tables), `invalidProducts` (array of invalid ID strings)
