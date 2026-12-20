extends Node2D
var small_boulder  		:= preload("res://small_boulder.tscn")
var medium_boulder  	:= preload("res://medium_boulder.tscn")
var action_node			:= preload("res://action.tscn")
const SMALL_BOULDER_RAD	:= 40
const MEDIUM_BOULDER_RAD:= 60 
var rnd 				:= RandomNumberGenerator.new()
const STARTING_RADIUS 	:= 100
var radius_now			:= STARTING_RADIUS
const tryes_per_pixel	:= 10
var radius_dictionary	:= {"small_boulder":SMALL_BOULDER_RAD,"medium_boulder":MEDIUM_BOULDER_RAD}
var boulders 	:Array	 = []
var action_list :Array	 = [["Basic attack",300,"up"],["Basic heal",300,"left"]]
var generated_action_list= []
var spawning_boulder
var boulder_to_spawn
var actions
@onready var starting_pos = $Spawn.global_position
func _ready():
	rnd.randomize()
	generate_boulders()
	create_boulders()
	generate_actions()
	create_action()
	%map_window.copy_action_map()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass



func create_boulders():
	for boulder in boulders:
		if boulder[1] == "small_boulder":
			spawning_boulder = small_boulder.instantiate()
		elif boulder[1] == "medium_boulder":
			spawning_boulder = medium_boulder.instantiate()
		spawning_boulder.global_position = boulder[0]
		add_child.call_deferred(spawning_boulder)
func generate_boulders():
	for i in range(1000):
		radius_now = STARTING_RADIUS + i
		for j in range(tryes_per_pixel):
			var rnd_boulder_angle = rnd.randf_range(0,2*PI)
			var boulder_pos = Vector2(cos(rnd_boulder_angle),sin(rnd_boulder_angle))*radius_now
			if rnd.randf() >= 0.9:	boulder_to_spawn = "small_boulder"
			else:				boulder_to_spawn = "medium_boulder"
			if is_position_free_boulder(boulder_pos,radius_dictionary[boulder_to_spawn]):
				boulders.append([boulder_pos,boulder_to_spawn])
func create_action():
	for action in generated_action_list:
		var spawning_action = action_node.instantiate()
		spawning_action.type = action[0]
		spawning_action.global_position = action[-1]
		add_child.call_deferred(spawning_action)
func generate_actions():
	for action in action_list:
		var buffer_list = []
		while true:
			var rnd_action_angle = rnd.randf_range(-PI/4,PI/4)
			match action[-1]:
				"down": rnd_action_angle += PI/2
				"left": rnd_action_angle += PI
				"up": rnd_action_angle += 3*PI/2
			var action_pos = Vector2(cos(rnd_action_angle),sin(rnd_action_angle))*action[1]
			if is_position_free_action(action_pos,5):
				buffer_list = action
				buffer_list.append(action_pos)
				generated_action_list.append(buffer_list)
				break
			else: continue
		



func is_position_free_boulder(new_pos: Vector2, new_radius: float) -> bool:
	for boulder in boulders:
		var distance = new_pos.distance_to(boulder[0])
		var min_distance = new_radius + radius_dictionary[boulder[1]]
		if distance < min_distance:
			return false
	return true
func is_position_free_action(new_pos: Vector2, new_radius: float) -> bool:
	for boulder in boulders:
		var distance = new_pos.distance_to(boulder[0])
		var min_distance = new_radius + radius_dictionary[boulder[1]] - 10
		if distance < min_distance:
			return false
	return true	
