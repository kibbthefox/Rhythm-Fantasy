extends AnimatedSprite2D

var distancesqr
var playing:bool = false


func _process(_delta: float) -> void:
	distancesqr = get_global_mouse_position().distance_squared_to(global_position)
	if distancesqr < 1200 and Input.is_action_just_pressed("lc"):
		click()


func click():
	if playing == false:
		playing = true
		frame = 1
		if $"../../menu".censor == true:
			$"../../Music".stream = load("res://assets/Songs/6c.mp3")
		else:
			$"../../Music".stream = load("res://assets/Songs/6.mp3")
		$"../../Music".play()
	else:
		playing = false
		frame = 0
		$"../../Music".stop()
