extends TextureButton


func _on_pressed() -> void:
	Globals.rings = [false, false, false, false, false, false, false, false]
	Globals.advance_scene()
