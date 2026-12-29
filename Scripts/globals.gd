extends Node

const LVL_1 = preload("uid://ciqu4ywmaajas")
const LVL_2 = preload("uid://cnilgbqxqw4g6")
const LVL_3 = preload("uid://btjgk1pd0d2l1")

var player: CharacterBody2D
var curr_level = 1
var rings = 0

func advance_scene():
	curr_level += 1
	get_tree().change_scene_to_packed.call_deferred(
		get("LVL_" + str(curr_level)))

func collect_ring():
	rings += 1

func die():
	player.die()
