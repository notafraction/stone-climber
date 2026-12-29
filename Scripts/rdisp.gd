extends Label


func _ready() -> void:
	var total_rings = 0
	for ring in Globals.rings:
		if ring:
			total_rings += 1
	text = "×" + " " + str(total_rings)
