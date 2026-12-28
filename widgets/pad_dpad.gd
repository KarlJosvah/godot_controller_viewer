@tool
class_name PadDpad
extends PadWidget
## A "+" with a circle that moves toward the pressed direction(s).

## Distance from the center to the tip of each arm.
@export var extent := 60.0
@export var arm_width := 40.0
@export var dot_radius := 13.0

var direction := Vector2.ZERO


func _read_input() -> void:
	direction = Vector2(
			int(_pressed(JOY_BUTTON_DPAD_RIGHT)) - int(_pressed(JOY_BUTTON_DPAD_LEFT)),
			int(_pressed(JOY_BUTTON_DPAD_DOWN)) - int(_pressed(JOY_BUTTON_DPAD_UP)))


func _draw() -> void:
	var h := arm_width / 2.0
	var e := extent
	var plus := PackedVector2Array([
		Vector2(-h, -e), Vector2(h, -e), Vector2(h, -h), Vector2(e, -h),
		Vector2(e, h), Vector2(h, h), Vector2(h, e), Vector2(-h, e),
		Vector2(-h, h), Vector2(-e, h), Vector2(-e, -h), Vector2(-h, -h),
	])
	draw_colored_polygon(plus, IDLE)
	plus.append(plus[0])
	draw_polyline(plus, OUTLINE, 2.0)

	var active := direction != Vector2.ZERO
	var travel := extent - h
	draw_circle(direction.normalized() * travel, dot_radius,
			accent if active else OUTLINE, true, -1.0, true)

	_draw_text(label, Vector2(0, -extent - font_size))
	_draw_metric("X %+d   Y %+d" % [int(direction.x), int(direction.y)], extent)
