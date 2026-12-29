extends CharacterBody2D


const JUMP_SPEED = 800.0
const JUMP_COOL  = 0.2

const ROTATE_MAX = deg_to_rad(30.0)
const ROTATE_SPEED = 3.0

var inf_timer   = 0.0
var jump_buffer = INF


func _ready() -> void:
	Globals.player = self


func _physics_process(delta: float) -> void:
	
	jump_buffer += delta
	inf_timer   += delta
	
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	var direction := Vector2.from_angle(rotation - PI/2)
	
	if Input.is_action_just_pressed("jump"):
		jump_buffer = 0.0
	
	if is_on_floor():
		velocity = Vector2.ZERO
	
	if jump_buffer < JUMP_COOL and is_on_floor():
		jump_buffer = INF
		velocity = JUMP_SPEED * direction
	
	rotation = ROTATE_MAX * sin(ROTATE_SPEED * inf_timer)
	move_and_slide()


func die():
	get_tree().reload_current_scene.call_deferred()
