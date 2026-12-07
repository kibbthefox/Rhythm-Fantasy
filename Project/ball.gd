extends HSlider


func _ready() -> void:
	$".".value = 75


func _process(_delta: float) -> void:
	$"../../Music".volume_db = $".".value/2 - 45
	$"../../Menu".volume_db = $".".value/2 - 45
