extends Label

@onready var timer: Timer = $Timer

var countdown: int = 30

func updateLabelText() -> void:
	text = str(countdown)

func _ready() -> void:
	updateLabelText()

	timer.wait_time = 1
	timer.start()

	Controller.game_win.connect(win_game)

func _on_timer_timeout() -> void:
	if countdown > 0:
		countdown -= 1
		updateLabelText()
	else:
		timer.stop()

		if Controller.coin < Controller.TARGET_COIN:
			show_lose()

func show_lose():
	var status = get_node_or_null("../StatusLabel")

	if status:
		status.text = "💀 YOU LOSE 💀"

	await get_tree().create_timer(2.0).timeout

	Controller.reset_coin()
	get_tree().reload_current_scene()

func win_game():
	timer.stop()

	var status = get_node_or_null("../StatusLabel")

	if status:
		status.text = "🎉 YOU WIN 🎉"

	await get_tree().create_timer(2.0).timeout

	Controller.reset_coin()
	get_tree().reload_current_scene()
