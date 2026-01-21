@tool
extends Node2D

# abandoing this since it's too complicated and won't be core for my game
# will use https://github.com/nathanhoad/godot_dialogue_manager

@export var text_to_render: String:
	set(value):
		text_to_render = value
		
		# it seems that setter runs before DialogBox is added to tree
		# in that moment, $Label is not ready, thus this check
		if $Label: 
			$Label.text = value

@export var speed: float

var started: bool

# will increase this float each frame using delta, then assign
# the rounded value to $Label.visible_characters. this will result
# in a constant speed. assigning directly to $Label.visible_characters
# does not work because it floors the assigned value, so i can't add to it
# slowly
var visible_characters: float

var character_pivot

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.size = $ColorRect.size
	$Label.visible_characters = 0.0
	visible_characters = 0.0
	started = false
	
func start() -> void:
	prints("starting")
	started = true
	
func forward() -> void:
	prints("forward")
	
func finish() -> void: 
	pass

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		if !started:
			start()
		else:
			forward()
			
	if Input.is_action_just_pressed("ui_cancel"):
		finish()
		
	if started:
		visible_characters += speed * delta
		$Label.visible_characters = visible_characters
		
	prints("skipped lines", $Label.lines_skipped)
		
