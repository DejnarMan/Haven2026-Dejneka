extends Node2D
var small_boulder  		:= preload("res://small_boulder.tscn")
var medium_boulder  	:= preload("res://medium_boulder.tscn")
var action_node			:= preload("res://action.tscn")
var cloud_node			:= preload("res://cloud.tscn")
const SMALL_BOULDER_RAD	:= 40
const MEDIUM_BOULDER_RAD:= 60 
var rnd 				:= RandomNumberGenerator.new()
const STARTING_RADIUS 	:= 100
var radius_now			:= STARTING_RADIUS
const tryes_per_pixel	:= 200
var radius_dictionary	:= {"small_boulder":SMALL_BOULDER_RAD,"medium_boulder":MEDIUM_BOULDER_RAD}
var boulders 	:Array	 = []
var action_list :Array	 = [["Basic attack",300,"up"],["Basic heal",300,"left"]]
var generated_action_list= []
var spawning_boulder
var boulder_to_spawn
var actions
var clouds	
func copy_action_map():
	boulders = %action_map.boulders
	generated_action_list = %action_map.generated_action_list
	rnd.randomize()
	create_boulders()
	create_action()
func _ready():
	pass

func _process(_delta):
	if Input.is_action_just_pressed("zoom_in") and visible: %Camera2D.zoom *= 1.2
	if Input.is_action_just_pressed("zoom_out") and visible: %Camera2D.zoom /= 1.2
	if Input.is_action_just_pressed("action_map_visible"):
		visible = not visible
		if visible: %Slime.state = "Paused"
		else: %Slime.state = "Encounter"
func create_boulders():
	for boulder in boulders:
		if boulder[1] == "small_boulder":
			spawning_boulder = small_boulder.instantiate()
		elif boulder[1] == "medium_boulder":
			spawning_boulder = medium_boulder.instantiate()
		spawning_boulder.global_position = boulder[0]
		$SubViewportContainer/SubViewport/action_map_map.add_child.call_deferred(spawning_boulder)

func create_action():
	for action in generated_action_list:
		var spawning_action = action_node.instantiate()
		spawning_action.type = action[0]
		spawning_action.global_position = action[-1]
		$SubViewportContainer/SubViewport/action_map_map.add_child.call_deferred(spawning_action)
