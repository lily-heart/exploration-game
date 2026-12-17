extends Control
class_name PlayerUI

signal fade_complete

@onready var fade_rect: ColorRect = $"CanvasLayer/Fade"

# Debug
@onready var fps_label: Label = $"CanvasLayer/Debug/FPSLabel"

func _process(_delta: float) -> void:
	fps_label.text = "FPS: " + str(int(Engine.get_frames_per_second()))

func fade_in_screen(time: float) -> void:
	Global.player.input_enabled = false
	var tween: Tween = create_tween()
	tween.tween_property(fade_rect, "color", Color(0,0,0,1), time)
	tween.play()
	await tween.finished
	fade_complete.emit()

func fade_out_screen(time: float) -> void:
	var tween: Tween = create_tween()
	tween.tween_property(fade_rect, "color", Color(0,0,0,0), time)
	tween.play()
	await tween.finished
	fade_complete.emit()
	Global.player.input_enabled = true
