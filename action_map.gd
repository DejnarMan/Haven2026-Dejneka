extends Node2D
var small_boulder  		:= preload("res://small_boulder.tscn")
var medium_boulder  	:= preload("res://medium_boulder.tscn")
const SMALL_BOULDER_RAD	:= 40
const MEDIUM_BOULDER_RAD:= 60 
var rnd 				:= RandomNumberGenerator.new()
const STARTING_RADIUS 	:= 100
var radius_now			:= STARTING_RADIUS
const tryes_per_pixel	:= 20
var boulders 	:Array	 = []
var radius_dictionary	:= {"small_boulder":SMALL_BOULDER_RAD,"medium_boulder":MEDIUM_BOULDER_RAD}
var spawning_boulder
var boulder_to_spawn
func _ready():
	rnd.randomize()
	generate_action_map()
	create_action_map()
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass



func create_action_map():
	for boulder in boulders:
		if boulder[1] == "small_boulder":
			spawning_boulder = small_boulder.instantiate()
		elif boulder[1] == "medium_boulder":
			spawning_boulder = medium_boulder.instantiate()
		spawning_boulder.global_position = boulder[0]
		get_tree().current_scene.add_child.call_deferred(spawning_boulder)
func generate_action_map():
	for i in range(1000):
		for j in range(tryes_per_pixel):
			var rnd_angle = rnd.randf_range(0,2*PI)
			var boulder_pos = Vector2(cos(rnd_angle),sin(rnd_angle))*radius_now
			if rnd.randf() >= 0.9:	boulder_to_spawn = "small_boulder"
			else:				boulder_to_spawn = "medium_boulder"
			if is_position_free(boulder_pos,radius_dictionary[boulder_to_spawn]):
				boulders.append([boulder_pos,boulder_to_spawn])
		radius_now = STARTING_RADIUS + i
func is_position_free(new_pos: Vector2, new_radius: float) -> bool:
	for boulder in boulders:
		var distance = new_pos.distance_to(boulder[0])
		var min_distance = new_radius + radius_dictionary[boulder[1]]
		if distance < min_distance:
			return false
	return true
