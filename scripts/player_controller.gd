extends CharacterBody3D

@export var walk_speed := 5.0
@export var sprint_speed := 8.5
@export var gravity := 22.0

@onready var camera_pivot: Node3D = $CameraPivot
@onready var name_label: Label3D = $NameLabel

func _enter_tree() -> void:
	set_multiplayer_authority(str(name).to_int())

func _ready() -> void:
	name_label.text = "Jogador " + str(get_multiplayer_authority())
	$CameraPivot/Camera.make_current()

func _physics_process(delta: float) -> void:
	if not is_multiplayer_authority():
		return
	var direction := Vector3.ZERO
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var basis := camera_pivot.global_transform.basis
	direction = (basis * Vector3(input_dir.x, 0.0, input_dir.y)).normalized()
	if direction:
		var speed := sprint_speed if Input.is_action_pressed("sprint") else walk_speed
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0.0, walk_speed)
		velocity.z = move_toward(velocity.z, 0.0, walk_speed)
	velocity.y -= gravity * delta
	move_and_slide()

func remove_player(id: int) -> void:
	if get_multiplayer_authority() == id:
		queue_free()
