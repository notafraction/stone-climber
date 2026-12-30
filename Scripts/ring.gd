extends Area2D


func _ready() -> void:
	if Globals.rings[Globals.curr_level - 1]: queue_free()
	$AnimatedSprite2D.play("default")


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		Globals.collect_ring()
		queue_free()
