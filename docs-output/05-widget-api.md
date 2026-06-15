# widget.* API Reference

## Overview
Widget library provides pre-built UI components including buttons, scroll views, table views, sliders, switches, and more.

Requires: `local widget = require( "widget" )`

## Functions

### widget.newButton( options )
Creates a ButtonWidget. Options:
- `id`, `x`, `y`, `left`, `top`
- `label`, `font`, `fontSize`, `labelColor`, `labelAlign`, `labelXOffset`, `labelYOffset`
- `isEnabled`, `onPress`, `onRelease`, `onEvent`
- Constructions: **2-Image** (`defaultFile`, `overFile`, `width`, `height`), **2-Frame** (`sheet`, `defaultFrame`, `overFrame`), **Shape** (`shape`, `fillColor`, `strokeColor`), **9-Slice** (`sheet`, frame names)

```lua
local button = widget.newButton( {
    left = 100, top = 200, id = "btn1",
    label = "Press Me", onEvent = handleEvent
} )
```

### widget.newPickerWheel( options )
Creates a PickerWheelWidget. Options:
- `columns` (table of column configs with `labels`, `width`, `align`, `startIndex`)
- `font`, `fontSize`, `fontColor`, `fontColorSelected`, `columnColor`
- `style` (`"resizable"` or fixed), `width`, `rowHeight`, `onValueSelected`
- Image sheet customization: `sheet`, frame indices for border, fade, selection

### widget.newProgressView( options )
Creates a ProgressViewWidget. Options:
- `width`, `left`, `top`, `isAnimated`
- Image sheet: `fillOuterLeftFrame`, `fillOuterMiddleFrame`, `fillOuterRightFrame`, `fillInnerLeftFrame`, `fillInnerMiddleFrame`, `fillInnerRightFrame`
- Methods: `setProgress()`, `getProgress()`, `resizeView()`

### widget.newScrollView( options )
Creates a ScrollViewWidget. Options:
- `width`, `height`, `scrollWidth`, `scrollHeight`
- `friction`, `horizontalScrollDisabled`, `verticalScrollDisabled`, `isLocked`, `isBounceEnabled`, `listener`
- `backgroundColor`, `hideBackground`, `hideScrollBar`, `scrollBarOptions`, `topPadding`, `bottomPadding`, `leftPadding`, `rightPadding`
- Methods: `getContentPosition()`, `getView()`, `scrollToPosition()`, `scrollTo()`, `setIsLocked()`, `setScrollWidth()`, `setScrollHeight()`, `takeFocus()`, `setSize()`

### widget.newSegmentedControl( options )
Creates a SegmentedControlWidget. Options:
- `segments` (table of labels), `segmentColor`, `defaultIndex`, `onPress`, `selectedColor`
- Methods: `setSegmentColor()`, `insertSegment()`, `removeSegment()`

### widget.newSlider( options )
Creates a SliderWidget. Options:
- `left`, `top`, `width`, `value`, `orientation`, `min`, `max`
- `onPress`, `onRelease`, `listener`
- Methods: `setValue()`, `getValue()`

### widget.newSpinner( options )
Creates a SpinnerWidget (activity indicator). Options:
- `x`, `y`, `width`, `height`, `id`
- Methods: `start()`, `stop()`, `isSpinning()`

### widget.newStepper( options )
Creates a StepperWidget (increment/decrement control). Options:
- `left`, `top`, `minimumValue`, `maximumValue`, `stepSize`, `initialValue`, `onPress`
- Methods: `getValue()`, `setValue()`

### widget.newSwitch( options )
Creates a SwitchWidget (on/off toggle). Options:
- `left`, `top`, `onPress`, `onRelease`, `isOn`, `id`
- Methods: `setState()`, `getState()`

### widget.newTabBar( options )
Creates a TabBarWidget. Options:
- `top`, `left`, `width`, `buttons` (array of tab definitions)
- Methods: `selectTab()`

### widget.newTableView( options )
Creates a TableViewWidget. Options:
- `left`, `top`, `width`, `height`, `noLines`, `backgroundColor`
- `hideBackground`, `hideScrollBar`, `listener`, `friction`, `isLocked`, `isBounceEnabled`
- Methods: `insertRow()`, `deleteRow()`, `scrollToIndex()`, `scrollToY()`, `getNumRows()`, `getRowAtIndex()`
- Row events: `"press"` (touch began), `"tap"` (touch ended), `"swipe"`

### widget.setTheme( theme )
Sets the widget theme. Themes: `"widget_theme_android"`, `"widget_theme_ios"`, `"widget_theme_ios7"`, `"widget_theme_android_holo_dark"`, `"widget_theme_android_holo_light"`.
