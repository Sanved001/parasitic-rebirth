extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	var input_direction = Input.get_vector('left',"right",'up',"down")
	velocity = input_direction * SPEED
	if Input.is_action_just_pressed("attack"):
		SignalBus.Damage_Player.emit(20, true)
		
	SignalBus.Damage_Player.emit(5*delta, false)
	move_and_slide()
