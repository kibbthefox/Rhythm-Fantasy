extends Sprite2D

var going:bool = false
var time:int = 16
var clonebool:bool = false
var startpos = -1416.0


func _ready() -> void:
	position.y = startpos

# Clones every beat when active and moves them forward
func _physics_process(_delta: float) -> void:
	if going == true:
		time +=  1
		if time > 15:
			clone()
			time = 1
	else:
		time = 16

# Deletes Clones
func _process(delta: float) -> void:
	if clonebool == true: 
		position.y += 10 * delta * Engine.physics_ticks_per_second
	if position.y >= 1454.0:
		queue_free()
	if clonebool == false:
		if G.broken[int(self.name)] == true:
			G.holdstatus[int(self.name)] = 2
			going = false
			get_tree().call_group("clones" + self.name, "queue_free")

# Clones
func clone():
	var copy = self.duplicate()
	copy.clonebool = true
	copy.add_to_group("clones" + self.name)
	get_parent().add_child(copy)
