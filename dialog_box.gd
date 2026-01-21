@tool
extends Node2D

@export var text_to_render: String:
	set(value):
		text_to_render = value
		
		# it seems that setter runs before DialogBox is added to tree
		# in that moment, $Label is not ready, thus this check
		if $Label: 
			$Label.text = value

@export var speed: float

var started: bool
var visible_characters: float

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
		prints("increasing to", visible_characters)
		$Label.visible_characters = visible_characters
		
