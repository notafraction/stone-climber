extends CharacterBody2D


const JUMP_SPEED  = 800.0
const JUMP_COOL   = 0.2
const MIDAIR_TURN = 2.0

const CENTER_FORCE = 0.9
const TURN_FORCE   = 10.0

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
	elif velocity.length() > 10.0:
		velocity += Vector2.from_angle(rotation - PI/2) * MIDAIR_TURN
	
	if jump_buffer < JUMP_COOL and is_on_floor():
		jump_buffer = INF
		velocity = JUMP_SPEED * direction
	
	var turn_dir = Input.get_axis("left", "right")
	rotation += turn_dir * TURN_FORCE * (1.0 / (abs(rotation) + 1.0)) * delta
	rotation *= pow(CENTER_FORCE, delta * 60.0)
	
	print(velocity.angle())
	move_and_slide()


func die():
	get_tree().reload_current_scene.call_deferred()
