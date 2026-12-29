extends Node

const LVL_0 = preload("uid://3qd6mplq722o")  # Start
const LVL_1 = preload("uid://ciqu4ywmaajas")
const LVL_2 = preload("uid://cnilgbqxqw4g6")
const LVL_3 = preload("uid://bn6jxfh6blyxo")
const LVL_4 = preload("uid://k8j5jchrlucf")
const LVL_5 = preload("uid://btjgk1pd0d2l1")
const LVL_6 = preload("uid://lgrim8i54vrs")  # End

var player: CharacterBody2D
var curr_level = 0
var rings: Array = [false, false, false, false, false, false, false, false]

func advance_scene():
	curr_level += 1
	if curr_level == 7: curr_level = 1
	get_tree().change_scene_to_packed.call_deferred(
		get("LVL_" + str(curr_level)))

func collect_ring():
	rings[curr_level - 1] = true

func die():
	player.die()
