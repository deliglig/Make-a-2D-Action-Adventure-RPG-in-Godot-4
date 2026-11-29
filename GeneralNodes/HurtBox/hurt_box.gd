class_name HurtBox extends Area2D

@export var damage : int = 1


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area_entered.connect( AreaEntered )
	print("HurtBox ready，监听已挂上")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func AreaEntered( a : Area2D) -> void:
	print("HurtBox 碰到Area：", a)
	if a is HitBox:
		print("识别到HitBox，调用TakeDamage")
		a.TakeDamage( damage )
	pass
