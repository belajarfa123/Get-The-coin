extends Node

var coin: int = 0
const TARGET_COIN = 3

signal my_coin(coin: int)
signal game_win()

func add_coin() -> void:
	coin += 1
	print("coin =", coin)

	emit_signal("my_coin", coin)

	if coin >= TARGET_COIN:
		emit_signal("game_win")

func reset_coin() -> void:
	coin = 0
	emit_signal("my_coin", coin)
