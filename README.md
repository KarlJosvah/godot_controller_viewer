# Controller Viewer

![Controller Viewer screenshot](assets/cover.png)

A small Godot app that visualizes live gamepad input. It displays the buttons,
D-pad, analog sticks, and triggers, making it useful for checking controller
behavior and stick drift.

## Requirements

- Godot Engine 4.7
- A gamepad recognized by Godot (optional; the app can also run without one)

## Run

1. Open this folder as a project in Godot.
2. Run the project (F6/F5, or the **Run Project** button).
3. Connect or use a gamepad. The viewer selects the first connected controller
   at startup and switches to another controller when it is used.

The status label shows the selected controller name and device ID. If no
controller is connected, it displays **No controller connected**.

## What it displays

- Face buttons, shoulder buttons, and system buttons light up when pressed.
- The D-pad shows its current direction.
- Stick indicators show the raw X/Y axis values and move with the stick. Raw
  values are shown without a deadzone, so stick drift remains visible.
- Stick-click buttons are indicated on the stick rings.
- Trigger gauges fill as pressure increases.

## Customize

The controller layout is defined in `controller_viewer.tscn`. Its widgets are
scripts in `widgets/`; their exported properties can be adjusted in the Godot
Inspector, including labels, colors, sizes, axis/button assignments, and metric
visibility. The widget scripts can also be reused in other scenes.

## Project files

- `controller_viewer.tscn` — main scene and controller layout
- `controller_viewer.gd` — selects and tracks the active controller
- `widgets/pad_widget.gd` — shared widget behavior and drawing helpers
- `widgets/pad_button.gd` — button indicator
- `widgets/pad_dpad.gd` — directional-pad indicator
- `widgets/pad_stick.gd` — analog stick indicator
- `widgets/pad_trigger.gd` — trigger gauge
