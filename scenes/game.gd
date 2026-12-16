extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var dialogue_dict:Dictionary[String, Array] = {
		'lorem' = ['Lorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat. In id cursus mi pretium tellus duis convallis. Tempus leo eu aenean sed diam urna tempor. Pulvinar vivamus fringilla lacus nec metus bibendum egestas. Iaculis massa nisl malesuada lacinia integer nunc posuere. Ut hendrerit semper vel class aptent taciti sociosqu. Ad litora torquent per conubia nostra inceptos himenaeos.',
		'uhmmmmmm hmm',
		'こんにちはみなさんきょうはなにがする？']
	}
	
	SignalBus.Show_Dialogue.emit('dev', dialogue_dict, 'lorem')

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
