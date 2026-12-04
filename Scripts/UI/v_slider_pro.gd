class_name VSliderPro

extends VSlider

@export var slide_time: float

var value_tween: Tween

func set_value_slide(in_value: float):
	if value_tween and value_tween.is_running():
		value_tween.kill()
	value_tween = create_tween()
	value_tween.tween_property(self, "value", in_value, slide_time).as_relative().from_current().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)

func kill_slide():
	if value_tween:
		value_tween.kill()
