extends CanvasLayer
@export var Dialogue_Label:Label
@export var Speaker_Label:Label
@onready var visible_character_timer: Timer = $Visible_Character_Timer
var dialogue_progress_active:bool = false
var dialogue_array_length:int = 0
var dialogue_progression_count:int = 0
var dialogue_array:Array
var max_line_index:int = 0
var line_index:int = 0
var dialogue_is_busy:bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	SignalBus.Show_Dialogue.connect(Show_Dialogue)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if dialogue_progress_active:
		if Input.is_action_just_pressed("attack"):
			Dialogue_Label.visible_characters = dialogue_array_length
			dialogue_progress_active = false
		elif dialogue_array_length > Dialogue_Label.visible_characters:
			if visible_character_timer.is_stopped():
				Dialogue_Label.visible_characters += 1
				visible_character_timer.start()
		else:
			dialogue_progress_active = false
			
	elif Input.is_action_just_pressed("attack") and Dialogue_Label.visible_characters >= dialogue_array_length:
		line_index += 1
		if line_index >= max_line_index:
			visible = false
			dialogue_is_busy = false
		else:
			Update_Dialogue()
	

func Show_Dialogue(speaker:String, dictionary_of_text:Dictionary[String, Array], dialogue_key:String):
	if dialogue_is_busy:
		return
	visible = true
	dialogue_is_busy = true
	Speaker_Label.text = speaker
	line_index = 0
	Dialogue_Label.visible_characters = 0
	dialogue_array = dictionary_of_text[dialogue_key]
	Update_Dialogue()

func Update_Dialogue():
	Dialogue_Label.visible_characters = 0
	Dialogue_Label.text = dialogue_array[line_index]
	dialogue_array_length = len(dialogue_array[line_index])
	max_line_index = len(dialogue_array)
	dialogue_progress_active = true
