extends Sprite2D

var mousestartpos:float
var startpos:float
var distancesqr
var clickhelper:int = 1


func _process(_delta: float) -> void:
	distancesqr = get_global_mouse_position().distance_squared_to(global_position)
	if Input.is_action_just_released("lc"):
			clickhelper = 1
	if distancesqr < 5000 * clickhelper and Input.is_action_pressed("lc"):
		if Input.is_action_just_pressed("lc"):
			mousestartpos = get_global_mouse_position().x
			startpos = position.x
		click()


func click():
	clickhelper = 10000000
	if position.x <= 1317.0 and position.x >= 767.0:
		position.x = startpos + get_global_mouse_position().x - mousestartpos
	elif position.x > 1000.0:
		position.x = 1317.0
	elif position.x < 1000.0:
		position.x = 767.0
	$"../../Music".volume_db = (position.x - 767)/10 - 50
