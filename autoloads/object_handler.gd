extends Node

var loaded_objects: Array[Node3D] = []

func _process(_delta: float) -> void:
	pass

func spawn_object(object_scene: PackedScene, spawn_pos: Vector3 = Vector3.ZERO, spawn_rot: Vector3 = Vector3.ZERO) -> void:
	var loaded_object: Node3D = object_scene.instantiate()
	loaded_objects.append(loaded_object)
	loaded_object.position = spawn_pos
	loaded_object.rotation = spawn_rot
	Global.main_scene.add_child(loaded_object)
