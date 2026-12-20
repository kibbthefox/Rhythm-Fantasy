extends Node2D

var onoff:Array = [1,0,1]
var alphabet:Array = ['q','w','e','r','t','y','u','i','o','p','a','s','d','f','g','h','j','k','l','z','x','c','v','b','n','m']
var keybind:Array = [' ',' ',' ',' ']
var kbhelp:int = 0
var censor:bool = false
var lyrics:bool = true
var bestcombo:int = 0
var lyricstartpos: Array = [1304.0,0,0,0,0,1604.0,0,0,0,0]
var songhelp:Array = [G.myboy,0,0,0,0,G.bodys,0,0,0,0]
var lyrichelp:Array = [L.myboy,L.beachlid,0,0,0,L.bodys,0,0,0,0,0,0,0,0,0,L.bodysc,0,0,0,0]
var songbpm:Array = [115,0,0,0,0,144,0,0,0,0]

func _ready() -> void:
	$"../disclaimer".visible = true


# Songs
func _on_play_pressed() -> void:
	$"../songs".visible = true
	self.visible = false
func _on_back_songs_pressed() -> void:
	self.visible = true
	$"../songs".visible = false
func _on_songs_pressed(song:int) -> void:
	$"../songs".visible = false
	$"../Menu".stop()
	$"../lyrics".text = lyrichelp[song - 1]
	Engine.physics_ticks_per_second = songbpm[song - 1]
	if censor == true:
		if song == 6:
			$"../lyrics".text = lyrichelp[song - 1+10]
			$"../Music".stream = load("res://assets/Songs/"+str(song)+"c.mp3")
		else:
			$"../lyrics".text = lyrichelp[song - 1]
			$"../Music".stream = load("res://assets/Songs/"+str(song)+".mp3")
	else:
		$"../lyrics".text = lyrichelp[song - 1]
		$"../Music".stream = load("res://assets/Songs/"+str(song)+".mp3")
	$"..".song = songhelp[song - 1]
	$"../lyrics".position.y = lyricstartpos[song - 1]
	$"..".playing = true


# About
func _on_about_pressed() -> void:
	$"../about".visible = true
	self.visible = false
func _on_back_about_pressed() -> void:
	self.visible = true
	$"../about".visible = false


# Settings
func _on_settings_pressed() -> void:
	$"../settings".visible = true
	$"../menu".visible = false
	$"../Menu".stream_paused = true
func _on_back_settings_pressed() -> void:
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
		lyrics = false
		onoff[2] = 0
	else:
		$"../settings/lyrics".text = "Lyrics: on"
		lyrics = true
		onoff[2] = 1
func _on_change_pressed() -> void:
	$"../keybindchange".visible = true
	$"../settings".visible = false
func _on_censor_pressed() -> void:
	if censor == false:
		censor = true
		$"../settings/censor".text = "Censoring: on"
	else:
		censor = false
		$"../settings/censor".text = "Censoring: off"


# Loads level finish screen
func _on_music_finished() -> void:
	if $"../settings".visible == false:
		if $"..".song == G.myboy:
			if G.points > G.Highscores[5]:
				G.Highscores[5] = floor(G.points)
			$"../finished/title".text="My Boy (Twin Fantasy)"
			$"../finished/highscore".text = "Highscore
" + str(int(G.Highscores[0]))
			get_tree().root.get_node("Scene").get_node("songs").get_node("hsmyboy").text = "Highscore : "+str(int(G.Highscores[0]))
		if $"..".song == G.bodys:
			if G.points > G.Highscores[0]:
				G.Highscores[0] = floor(G.points)
			$"../finished/title".text="Bodys"
			$"../finished/highscore".text = "Highscore
" + str(int(G.Highscores[5]))
			get_tree().root.get_node("Scene").get_node("songs").get_node("hsbodys").text = "Highscore : "+str(int(G.Highscores[5]))
		$"..".playing = false
		$"..".beattime = 1
		$"..".measuretime = 1
		$"..".beat = 1
		$"..".song = [1]
		$"..".select = 0
		$"..".bp = $"..".song[0]
		$"../finished/combo".text = "Best Combo
" + str(bestcombo)
		$"../finished/points".text = "Points
" + str(int(floor(G.points)))
		print(G.hitrate[0],G.hitrate[1],G.hitrate[2],G.hitrate[3])
		$"../finished/accuracy".text = "Accuracy
"+str(snappedf((float(G.hitrate[0]+G.hitrate[1]+G.hitrate[2])/float(G.hitrate[0]+G.hitrate[1]+G.hitrate[2]+G.hitrate[3])*100),0.01))+"%"
		$"../finished/miss".text = "</3
" + str(G.hitrate[3])
		$"../finished/eh".text = "eh
" + str(G.hitrate[2])
		$"../finished/swag".text = "swag
" + str(G.hitrate[1])
		$"../finished/myboy".text = "my boy
" + str(G.hitrate[0])
		$"../finished".visible = true
func _on_done_pressed() -> void:
	$"../Menu".play()
	$"../songs".visible = true
	$"../finished".visible = false
	G.combo = 0
	bestcombo = 0
	G.points = 0
	G.hitrate = [0,0,0,0]


func _process(_delta: float) -> void:
	if G.combo > bestcombo:
		bestcombo = G.combo
	if lyrics == true:
		$"../lyrics".visible = true
	else:
		$"../lyrics".visible = false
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
