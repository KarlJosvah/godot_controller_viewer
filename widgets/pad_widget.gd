@tool
class_name PadWidget
extends Node2D
## Base for every controller widget: shared look, metric text and active device.
## Widgets draw around their own origin, so move the node to move the widget.

const IDLE := Color("2b303b")
const OUTLINE := Color("59617a")
const TEXT := Color("e6e9f0")
const TEXT_DIM := Color("8f98ad")

## Joypad every widget reads from; -1 means none. Set by controller_viewer.gd.
static var device := -1

@export var label := ""
@export var accent := Color("4cc2ff")
@export var show_metrics := true
@export_range(8, 32) var font_size := 14


func _process(_delta: float) -> void:
	# In the editor we only redraw, so inspector changes preview live.
	if not Engine.is_editor_hint():
		_read_input()
	queue_redraw()


## Override: copy the current input state into member variables.
func _read_input() -> void:
	pass


func _axis(axis: JoyAxis) -> float:
	return Input.get_joy_axis(device, axis) if device >= 0 else 0.0


func _pressed(button: JoyButton) -> bool:
	return device >= 0 and Input.is_joy_button_pressed(device, button)


## Draws text centered horizontally and vertically on [param center].
func _draw_text(text: String, center: Vector2, color := TEXT, size := font_size) -> void:
	var font := ThemeDB.fallback_font
	var width := font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x
	var baseline := (font.get_ascent(size) - font.get_descent(size)) / 2.0
	draw_string(font, center + Vector2(-width / 2.0, baseline), text,
			HORIZONTAL_ALIGNMENT_LEFT, -1, size, color)


## Draws one metric line below the widget; [param bottom] is its lower edge.
func _draw_metric(text: String, bottom: float, line := 0) -> void:
	if show_metrics:
		_draw_text(text, Vector2(0, bottom + font_size + line * (font_size + 4)), TEXT_DIM)


## Signed, fixed-width number that never shows "-0.00".
func _signed(value: float) -> String:
	return "%+.2f" % (snappedf(value, 0.01) + 0.0)
