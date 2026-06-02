extends Label

func _ready():
	text = ""

	Controller.game_win.connect(show_win)

func show_win():
	text = "🎉 YOU WIN 🎉"
