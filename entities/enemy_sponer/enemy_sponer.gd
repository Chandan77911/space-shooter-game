extends Node

var enemy_scene = preload("res://entities/Enemies/enemy.tscn")

func _ready() -> void:
	# FIX: Connect the Area2D signal directly. 
	# Removed '.timeout' and used the modern Callable syntax.
	var boundary = get_parent().get_node_or_null("Boundary")
	if boundary:
		boundary.area_entered.connect(_the_end)

	# Timer Setup
	var timer = Timer.new()
	add_child(timer)
	timer.wait_time = 1.2
	timer.timeout.connect(_create_enemy)
	timer.start()

func _create_enemy():
	var enemy = enemy_scene.instantiate()
	var enemies_node = get_parent().get_node_or_null("Enemies")
	if enemies_node:
		enemies_node.add_child(enemy)

func _the_end(area: Area2D):
	# Note: area_entered passes an Area2D, not a Node/Body.
	# Check if the thing entering the boundary is an enemy.
	if area.is_in_group("enemies") or area is Enemy:
		get_tree().paused = true # In Godot 4, use .paused instead of set_pause()
