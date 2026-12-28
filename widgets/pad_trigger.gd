@tool
class_name PadTrigger
extends PadWidget
## Vertical gauge that fills from the bottom with trigger pressure.

@export var axis := JOY_AXIS_TRIGGER_LEFT
@export var size := Vector2(44, 100)

var value := 0.0


func _read_input() -> void:
	value = clampf(_axis(axis), 0.0, 1.0)


func _draw() -> void:
	var rect := Rect2(-size / 2.0, size)
	draw_rect(rect, IDLE)
	var fill := size.y * value
	draw_rect(Rect2(rect.position.x, rect.end.y - fill, size.x, fill), accent)
	draw_rect(rect, OUTLINE, false, 2.0)

	_draw_text(label, Vector2(0, -size.y / 2.0 - font_size))
	_draw_metric("%.2f" % value, size.y / 2.0)
