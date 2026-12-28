@tool
class_name PadStick
extends PadWidget
## Analog stick: a dot in a circular area. The ring lights up on stick click.

@export var axis_x := JOY_AXIS_LEFT_X
@export var axis_y := JOY_AXIS_LEFT_Y
@export var click_button := JOY_BUTTON_LEFT_STICK
@export var click_label := "L3"
@export var radius := 60.0
@export var dot_radius := 9.0
@export var dot_color := Color("ff3b3b")

var value := Vector2.ZERO
var is_down := false


func _read_input() -> void:
	# Raw axes, no deadzone: drift stays visible. +Y is down, as Godot reports it.
	value = Vector2(_axis(axis_x), _axis(axis_y))
	is_down = _pressed(click_button)


func _draw() -> void:
	draw_circle(Vector2.ZERO, radius, IDLE, true, -1.0, true)
	draw_line(Vector2(-radius, 0), Vector2(radius, 0), Color(OUTLINE, 0.5), 1.0)
	draw_line(Vector2(0, -radius), Vector2(0, radius), Color(OUTLINE, 0.5), 1.0)
	draw_arc(Vector2.ZERO, radius, 0, TAU, 64, accent if is_down else OUTLINE,
			6.0 if is_down else 2.0, true)
	draw_line(Vector2.ZERO, value * radius, Color(dot_color, 0.5), 2.0, true)
	draw_circle(value * radius, dot_radius, dot_color, true, -1.0, true)

	_draw_text(label, Vector2(0, -radius - font_size))
	_draw_metric("X %s   Y %s" % [_signed(value.x), _signed(value.y)], radius)
	_draw_metric("%s %d" % [click_label, int(is_down)], radius, 1)
