extends Node3D

@export var player_scene: PackedScene
@export var map_scene: PackedScene

func _ready() -> void:
	Global.main_scene = self
	ObjectHandler.spawn_object(player_scene)
	MapHandler.load_map(map_scene)
