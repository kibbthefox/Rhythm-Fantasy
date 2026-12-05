extends Node2D

var onoff:Array = [1,0,1]
var alphabet:Array = ['q','w','e','r','t','y','u','i','o','p','a','s','d','f','g','h','j','k','l','z','x','c','v','b','n','m']
var keybind:Array = [' ',' ',' ',' ']
var kbhelp:int = 0


func _ready() -> void:
	$"../disclaimer".visible = true


func _on_play_pressed() -> void:
	$"../songs".visible = true
	self.visible = false
func _on_back_songs_pressed() -> void:
	self.visible = true
	$"../songs".visible = false


func _on_about_pressed() -> void:
	pass # Replace with function body.


func _on_settings_pressed() -> void:
	$"../settings".visible = true
	$"../menu".visible = false
	$"../Menu".stream_paused = true
func _on_back_settings_pressed() -> void:
	print("back")
	$"../menu".visible = true
	$"../Menu".stream_paused = false
	$"../settings".visible = false
	$"../Music".stop()
	$"../settings/testaudio".frame = 0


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


func _on_change_pressed() -> void:
	$"../keybindchange".visible = true
	$"../settings".visible = false


func _process(_delta: float) -> void:
	if $"../keybindchange".visible == true:
		for i in 26:
			if Input.is_action_just_pressed(alphabet[i]):
				if not keybind.has(alphabet[i]):
					keybind[kbhelp] = alphabet[i]
					kbhelp += 1
		$"../keybindchange/keybinds".text = keybind[0]+' '+keybind[1]+' '+keybind[2]+' '+keybind[3]
		$"../settings/keybinds2".text = keybind[0]+' '+keybind[1]+' '+keybind[2]+' '+keybind[3]
	if keybind[3] != ' ':
		$"../settings".visible = true
		$"../keybindchange".visible = false
		kbhelp = 0
		for i in 4:
			get_tree().root.get_node("Scene").get_node("open").get_node(str(i)).keybind = keybind[i]
		keybind = [' ',' ',' ',' ']


func _on_songs_pressed(song:int) -> void:
	$"../songs".visible = false
	$"../Menu".stop()
	if song == 6:
		$"..".song = G.bodys
		$"../Music".stream = load("res://assets/Songs/06 Bodys.mp3")
		$"..".playing = true
