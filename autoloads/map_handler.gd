extends Node

signal map_loaded

var current_map: Map = null

func load_map(new_map: PackedScene) -> void:
	if current_map: current_map.queue_free()

	if Global.player:
		Global.player.ui.fade_in_screen(1)
		await Global.player.ui.fade_complete

		current_map = new_map.instantiate()
		Global.main_scene.add_child(current_map)
		Global.player.position = current_map.player_spawn_position

		Global.player.ui.fade_out_screen(1)
	else:
		current_map = new_map.instantiate()
		Global.main_scene.add_child(current_map)

	map_loaded.emit()
