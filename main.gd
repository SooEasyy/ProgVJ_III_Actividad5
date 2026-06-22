extends Control

var score = 0

@onready var frog = $Game/FrogIdle
@onready var score_label = $HBoxContainer/GamePanel/Score
@onready var sfx_player = $Game/FrogIdle/SFX
@onready var bgm_player = $Game/FrogIdle/BGM
@onready var game_area = $Game/GameArea
@onready var error_label = $HBoxContainer/GamePanel/ErrorLabel
var save_manager

func _ready():

	save_manager = load("res://Scripts/SaveManager.gd").new()

	print(save_manager)
	
	update_score()
	bgm_player.play()

func update_score():
	score_label.text = "SCORE: " + str(score)

func _input(event):

	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:

				var rect = game_area.get_global_rect()

				if rect.has_point(event.position):

					score += 1
					update_score()

					frog.global_position = event.position

					if $HBoxContainer/GamePanel/HBoxContainer/SFXButton.button_pressed:
						sfx_player.play()

func _on_bgm_button_toggled(toggled_on: bool) -> void:
	if toggled_on:
		bgm_player.play()
	else:
		bgm_player.stop()


func _on_sfx_button_toggled(toggled_on: bool) -> void:
	pass # Replace with function body.


func _on_save_01_pressed() -> void:
	save_manager.save_v01(
		score,
		$HBoxContainer/GamePanel/HBoxContainer/BGMButton.button_pressed
	)

	print("SAVE 0.1")
	print(OS.get_user_data_dir())


func _on_load_01_pressed() -> void:

	error_label.text = ""

	var data = save_manager.load_v01()

	if data == null:
		return

	if data.has("error"):
		error_label.text = data["error"]
		return

	score = data["score"]

	$HBoxContainer/GamePanel/HBoxContainer/BGMButton.button_pressed = data["bgm_enabled"]

	if data["bgm_enabled"]:
		bgm_player.play()
	else:
		bgm_player.stop()

	update_score()

	print("LOAD 0.1")

func _on_save_03_pressed() -> void:
	save_manager.save_v03(
		score,
		frog.global_position,
		$HBoxContainer/GamePanel/HBoxContainer/BGMButton.button_pressed,
		$HBoxContainer/GamePanel/HBoxContainer/SFXButton.button_pressed
	)

	print("SAVE 0.3")


func _on_load_03_pressed()-> void:

	var data = save_manager.load_v03()

	if data == null:
		return

	score = data["score"]

	frog.global_position = Vector2(
		data["frog_position"]["x"],
		data["frog_position"]["y"]
	)

	$HBoxContainer/GamePanel/HBoxContainer/BGMButton.button_pressed = data["bgm_enabled"]

	$HBoxContainer/GamePanel/HBoxContainer/SFXButton.button_pressed = data["sfx_enabled"]

	if data["bgm_enabled"]:
		bgm_player.play()
	else:
		bgm_player.stop()

	update_score()


func _on_clear_pressed() -> void:
	save_manager.clear_save()

	score = 0
	update_score()

	frog.global_position = Vector2(0, 0)
	$HBoxContainer/GamePanel/HBoxContainer/BGMButton.button_pressed = true
	$HBoxContainer/GamePanel/HBoxContainer/SFXButton.button_pressed = true
