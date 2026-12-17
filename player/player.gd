extends CharacterBody3D
class_name Player

@export_group("Movement")
@export var speed: float = 2
@export var jump_force: float = 2
@export var rotation_speed: float = 5

@onready var camera_pivot: Node3D = $"CameraPivot"
@onready var camera_arm: SpringArm3D = $"CameraPivot/SpringArm3D"
@onready var ui: PlayerUI = $"PlayerUI"

@onready var player_model: Node3D = $"PlayerModel"

var input_enabled: bool = false

var input_direction: Vector2
var move_direction: Vector3
var last_move_direction: Vector3 = Vector3.FORWARD

func _ready() -> void:
	Global.player = self
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _physics_process(delta: float) -> void:
	_handle_movement(delta)
	_handle_camera(Input.get_vector("look_right", "look_left", "look_down", "look_up"), Global.controller_sensitivity)


func _input(event: InputEvent) -> void:
	if (event is InputEventMouseMotion):
		var motion: Vector2 = -event.relative
		_handle_camera(motion)


func _handle_movement(delta: float) -> void:
	if input_enabled:
		input_direction = Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
		move_direction = (camera_pivot.transform.basis * Vector3(input_direction.x, 0, input_direction.y)).normalized()

	if is_on_floor():
		velocity.x = move_direction.x * speed
		velocity.z = move_direction.z * speed

		if (Input.is_action_pressed("jump")): velocity.y = jump_force

		if move_direction.length() > 0.1: last_move_direction = move_direction
	else:
		velocity += get_gravity() * delta

		velocity.x += move_direction.x * 0.04
		velocity.z += move_direction.z * 0.04


	var target_angle: float = Vector3.FORWARD.signed_angle_to(last_move_direction, Vector3.UP)
	player_model.rotation.y = lerp_angle(player_model.rotation.y, target_angle, delta * rotation_speed)
	move_and_slide()


func _handle_camera(motion: Vector2, sensitivity: float = Global.mouse_sensitivity) -> void:
	if !input_enabled: return

	camera_pivot.rotate_y(motion.x * sensitivity)
	camera_arm.rotate_x(motion.y * sensitivity)
	camera_arm.rotation.x = clamp(camera_arm.rotation.x, deg_to_rad(-75), deg_to_rad(50))
