extends CharacterBody2D


const JUMP_COOL    = 0.2
const MIDAIR_TURN  = 2.0
const JH_MIN_SQISH = 0.8

const JH_MAX_TIME  = 0.5
const JH_MIN_JUMP  = 400.0
const JH_MAX_JUMP  = 800.0

const CENTER_FORCE = 0.9
const TURN_FORCE   = 10.0

var inf_timer   = 0.0
var jump_buffer = INF
var jump_hold   = 0.0
var jump_hold_s = 0.0


func _ready() -> void:
	Globals.player = self


func _process(_delta: float) -> void:
	var diff = 1.0 - JH_MIN_SQISH
	var fraction_adv = jump_hold / JH_MAX_TIME
	var scale_val = JH_MIN_SQISH + (diff * fraction_adv)
	scale = 4.0 * Vector2(1.0, JH_MIN_SQISH / scale_val)


func _physics_process(delta: float) -> void:
	
	jump_buffer += delta
	inf_timer   += delta
	
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	var direction := Vector2.from_angle(rotation - PI/2)
	
	if Input.is_action_pressed("jump") and is_on_floor():
		jump_hold += delta
		jump_hold  = min(jump_hold, JH_MAX_TIME)
		jump_hold_s = jump_hold
	else:
		jump_hold = 0.0
	
	if Input.is_action_just_released("jump"):
		jump_buffer = 0.0
	
	if is_on_floor():
		velocity = Vector2.ZERO
	elif velocity.length() > 10.0:
		velocity += Vector2.from_angle(rotation - PI/2) * MIDAIR_TURN
	
	if jump_buffer < JUMP_COOL and is_on_floor():
		
		jump_buffer = INF
		
		var diff = JH_MAX_JUMP - JH_MIN_JUMP
		var fraction_adv = jump_hold_s / JH_MAX_TIME
		var jump_speed = JH_MIN_JUMP + (diff * fraction_adv)
		
		velocity = jump_speed * direction
	
	var turn_dir = Input.get_axis("left", "right")
	rotation += turn_dir * TURN_FORCE * (1.0 / (abs(rotation) + 1.0)) * delta
	rotation *= pow(CENTER_FORCE, delta * 60.0)
	
	move_and_slide()


func die():
	get_tree().reload_current_scene.call_deferred()
