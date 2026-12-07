extends CharacterBody3D
@export var speed = 50
@export var jump_velocity := 3.5
var target_velocity = Vector3.ZERO
@export var mouse_sensitivity := 0.002
var flashlight_on = false
var near_door = false
var start_time : float
var time_elapsed := 0.0
var near_lightswitch = false
@onready var flashlight: SpotLight3D = $Head/Flashlight
@onready var head: Node3D = $Head
func _ready() -> void:	
	start_time = Time.get_unix_time_from_system()
	flashlight.visible = false
	# Lock and hide the mouse cursor
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		# Rotate player left/right
		rotate_y(-event.relative.x * mouse_sensitivity)
		
		# Calculate and clamp vertical pitch directly
		var pitch = head.rotation.x - event.relative.y * mouse_sensitivity

		
		head.rotation.x = clampf(pitch, deg_to_rad(-89.0), deg_to_rad(89.0))
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event.is_action_pressed("Interact") and near_lightswitch:
		$"../SpotLight3D".visible = true
		$"../SpotLight3D2".visible = true
		$"../UI/Label".text = ""
		if time_elapsed >= 20:
			$"../UI/Label".text = "Nothing happens"
			await get_tree().create_timer(3).timeout
			$"../UI/Label".text = "Go outside and find out why
			the lights dont work"
			await get_tree().create_timer(2).timeout
			$"../UI/Label".text = ""
			
	if event.is_action_pressed("Interact") and near_door and time_elapsed >= 20:
		$"../Door B".rotation.y = -90
		$"../Door B".position.x = 14.5
		$"../Door B".position.y = 1.439
		$"../Door B".position.z = -4.049
	
func _physics_process(delta: float) -> void:
	if start_time:
		var time_now = Time.get_unix_time_from_system()
		time_elapsed = time_now - start_time
		print("%3.1f" %time_elapsed)
	if time_elapsed >= 20:
		$"../SpotLight3D".visible = false
		$"../SpotLight3D2".visible = false
		
	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_velocity
	var input_dir := Input.get_vector("left", "right", "forward", "back")
	var direction := (transform.basis * Vector3(input_dir.x, 0.0, input_dir.y)).normalized()

	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0.0, speed)
		velocity.z = move_toward(velocity.z, 0.0, speed)
	if Input.is_action_just_pressed("Flashlight"):
		flashlight_on = true
	if Input.is_action_just_pressed("Flashlight") and flashlight_on:
		flashlight_on = false
		flashlight.visible = not flashlight.visible
	
	
	move_and_slide()

func _on_door_area_body_entered(body: Node3D) -> void:
	near_door = true


func _on_door_area_body_exited(body: Node3D) -> void:
	near_door = false


func _on_area_3d_body_entered(body: Node3D) -> void:
	near_lightswitch = true


func _on_area_3d_body_exited(body: Node3D) -> void:
	near_lightswitch = false
