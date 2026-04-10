# Player Controller Script

extends KinematicBody2D

# Member variables
var speed = 200
var inventory = []
var current_weapon = null
var current_spell = null

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
    handle_movement(delta)
    handle_camera_control()

# Handle player movement
func handle_movement(delta):
    var direction = Vector2.ZERO
    if Input.is_action_pressed("ui_right"):
        direction.x += 1
    if Input.is_action_pressed("ui_left"):
        direction.x -= 1
    if Input.is_action_pressed("ui_down"):
        direction.y += 1
    if Input.is_action_pressed("ui_up"):
        direction.y -= 1

    direction = direction.normalized() * speed * delta
    move_and_collide(direction)

# Handle camera control
func handle_camera_control():
    var camera = get_node("../Camera2D")
    if camera:
        camera.position = position

# Add item to inventory
func add_to_inventory(item):
    inventory.append(item)

# Equip a weapon
func equip_weapon(weapon):
    current_weapon = weapon

# Equip a spell
func equip_spell(spell):
    current_spell = spell

# Basic attack with the current weapon
func attack_with_weapon():
    if current_weapon:
        print("Attacking with: " + current_weapon)

# Cast a spell
func cast_spell():
    if current_spell:
        print("Casting spell: " + current_spell)
