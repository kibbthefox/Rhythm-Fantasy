extends Node2D

var onoff:Array = [1,0,1]


func _ready() -> void:
	$"../disclaimer".visible = true


func _on_play_pressed() -> void:
	$"..".playing = true
	self.visible = false


func _on_about_pressed() -> void:
	pass # Replace with function body.


func _on_settings_pressed() -> void:
	$"../settings".visible = true
func _on_back_settings_pressed() -> void:
	$"../settings".visible = false


func _on_beatlines_pressed() -> void:
	if onoff[0] == 1:
		$"../settings/beatlines".text = "Beat Lines: off"
		$"../beat lines".visible = false
		onoff[0] = 0
	else:
		$"../settings/beatlines".text = "Beat Lines: on"
		$"../beat lines".visible = true
		onoff[0] = 1


func _on_ratings_pressed() -> void:
	if onoff[1] == 1:
		$"../settings/ratings".text = "Gay Rating: off"
		for i in 4:
			get_tree().root.get_node("Scene").get_node("ratingtext").get_node(str(i)).gayrating = false
		onoff[1] = 0
	else:
		$"../settings/ratings".text = "Gay Rating: on"
		for i in 4:
			get_tree().root.get_node("Scene").get_node("ratingtext").get_node(str(i)).gayrating = true
		onoff[1] = 1


func _on_lyrics_pressed() -> void:
	if onoff[2] == 1:
		$"../settings/lyrics".text = "Lyrics: off"
		$"../lyrics".visible = false
		onoff[2] = 0
	else:
		$"../settings/lyrics".text = "Lyrics: on"
		$"../lyrics".visible = true
		onoff[2] = 1
