extends Label

func get_coin(coin: int) -> void:
	text = str(coin) 

func _ready() -> void:
	Controller.my_coin.connect(get_coin)
