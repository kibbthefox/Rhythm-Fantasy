extends Node2D

var beattime:int = 1
var measuretime:int = 1
var beat:int = 1
var select:int = 0
var song:Array = [1]
var bp = song[0]
var playing:bool = false
var lyrichelp:Array = [G.myboy,[0],[0],[0],[0],G.bodys,[0],[0],[0],[0]]
var lyrichelptwo:Array = [0.072,0,0,0,0,0.075,0,0,0,0]

# Sets point + combo text
func _process(_delta: float) -> void:
	$points.text = "Points
"+str(int(G.points))
	$combo.text = "Combo
"+str(G.combo)

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed(str("lc")):
		$disclaimer.visible = false
	if playing == true:
		bp = song[select]
		# Starts song
		if bp == 5:
			$Music.play()
			select += 1
			bp = song[select]
		# helps 'bodys' get on tempo
		if bp == 6:
			for i in 32:
				get_tree().root.get_node("Scene").get_node("notes").get_node(str(i)).resetpos += 25
			select += 1
			bp = song[select]
		if bp == 7:
			for i in 32:
				get_tree().root.get_node("Scene").get_node("notes").get_node(str(i)).resetpos -= 25
			select += 1
			bp = song[select]
		# Tells notes to go
		if beattime == 1 and bp !=3 and bp !=5:
			go(song[select+beat])
		# Counts measures/beats
		beattime +=  1
		measuretime += 1
		if beattime > (240/bp) and bp !=3 and bp !=5:
			beat += 1
			beattime = 1
		if measuretime > 240 and bp !=3 and bp !=5:
			beat = 1
			select += bp + 1
			measuretime = 1
		# Makes lyrics scroll
		for i in 10:
			if song is Array:
				if song == lyrichelp[i]:
					$"lyrics".position.y -= lyrichelptwo[i]

# Tells notes to go
func go(notes:Array):
	if notes.has(1):
		for i in 4:
			if notes[i] == 1:
				get_tree().root.get_node("Scene").get_node("notes").get_node(str(i)).note(1)
	if notes.has(2):
		for i in 4:
			if notes[i] == 2:
				get_tree().root.get_node("Scene").get_node("notes").get_node(str(i)).note(2)
	if notes.has(3):
		for i in 4:
			if notes[i] == 3:
				get_tree().root.get_node("Scene").get_node("notes").get_node(str(i)).note(3)
