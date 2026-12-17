extends Node2D
@onready var health_bar_yellow: ColorRect = $HealthBarYellow
@onready var health_bar_red: ColorRect = $HealthBarRed
@onready var red_helath_moving: Timer = $Red_Helath_Moving



var target_health:float = 100
var current_health:float = 100
var health_unit:float


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	health_unit = health_bar_red.size.x/100 # divide by max health; 100 rn
	SignalBus.Deplete_Health.connect(Deplete_Health)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#current_health = lerp(current_health, target_health, delta)
	update_current_health()
	health_bar_red.size.x = current_health*health_unit
	#if current_health >= target_health-5 and current_health <= target_health+5:
		#health_bar_yellow.size.x = lerp(health_bar_yellow.size.x, health_bar_red.size.x, delta/2)

	
func Deplete_Health(HealthTo:float):
	target_health = HealthTo
	if red_helath_moving.is_stopped():
		red_helath_moving.start()


func _on_red_helath_moving_timeout() -> void:
	var yellow_health_bar_tween:Tween = self.create_tween()

	yellow_health_bar_tween.tween_property(health_bar_yellow, 'size:x', health_bar_red.size.x, 0.5)
func update_current_health():
	var current_health_tween:Tween = self.create_tween()
	current_health_tween.tween_property(self, 'current_health', target_health, 0.5)
