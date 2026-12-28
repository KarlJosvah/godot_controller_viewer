@tool
class_name PadButton
extends PadWidget
## On/off button. A square size gives a circle, a wide size gives a pill.

@export var button := JOY_BUTTON_A
@export var size := Vector2(52, 52)

var is_down := false


func _read_input() -> void:
	is_down = _pressed(button)


func _draw() -> void:
	var box := StyleBoxFlat.new()
	box.bg_color = accent if is_down else IDLE
	box.border_color = accent
	box.set_border_width_all(2)
	box.set_corner_radius_all(int(minf(size.x, size.y) / 2.0))
	box.corner_detail = 16
	draw_style_box(box, Rect2(-size / 2.0, size))
	_draw_text(label, Vector2.ZERO, Color.BLACK if is_down else TEXT)
	_draw_metric(str(int(is_down)), size.y / 2.0)
