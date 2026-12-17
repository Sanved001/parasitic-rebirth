extends Node2D

@onready var grace_period_timer: Timer = $GracePeriodTimer

var health:float = 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.Damage_Player.connect(Damage_Player)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func Damage_Player(damage:float, Trigger_Grace:bool):
	if not grace_period_timer.is_stopped():
		return
	
	health -= damage
	SignalBus.Deplete_Health.emit(health)
	if Trigger_Grace:
		grace_period_timer.start()
