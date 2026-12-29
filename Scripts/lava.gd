extends Node2D


const LAVA_SINGLE = preload("uid://dek5mfd44vblm")

const GRID_START  = Vector2(-500, 100)
const GRID_SIZE   = Vector2(16, 16) * 4.0
const GRID_AMT    = Vector2i(60, 3)


func _ready() -> void:
	for i in range(GRID_AMT.x):
		for j in range(GRID_AMT.y):
			var new_lava: AnimatedSprite2D = LAVA_SINGLE.instantiate()
			var offset = GRID_SIZE * Vector2(i, j)
			new_lava.global_position = GRID_START + offset
			new_lava.scale = Vector2.ONE * 4.0
			if j == 0: new_lava.play("flow")
			else: new_lava.play("solid")
			add_child(new_lava)
