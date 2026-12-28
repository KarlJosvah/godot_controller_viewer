extends Node2D
## Picks which joypad the widgets show: the one most recently used.

## How far an axis must move before its joypad takes over the display.
const SWITCH_THRESHOLD := 0.5

@onready var _status: Label = $Status


func _ready() -> void:
	Input.joy_connection_changed.connect(_on_joy_connection_changed)
	_select_first_device()


func _input(event: InputEvent) -> void:
	var used: bool = (event is InputEventJoypadButton and event.pressed) \
			or (event is InputEventJoypadMotion and absf(event.axis_value) > SWITCH_THRESHOLD)
	if used and event.device != PadWidget.device:
		_set_device(event.device)


func _on_joy_connection_changed(device: int, connected: bool) -> void:
	if connected and PadWidget.device < 0:
		_set_device(device)
	elif not connected and device == PadWidget.device:
		_select_first_device()


func _select_first_device() -> void:
	var pads := Input.get_connected_joypads()
	_set_device(-1 if pads.is_empty() else pads[0])


func _set_device(device: int) -> void:
	PadWidget.device = device
	if device < 0:
		_status.text = "No controller connected"
	else:
		_status.text = "%s  (device %d)" % [Input.get_joy_name(device), device]
