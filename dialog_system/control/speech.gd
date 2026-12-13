extends RichTextLabel

@onready var name_label: RichTextLabel = %NameLabel
@onready var dialog_anims: AnimationPlayer = %DialogAnimationPlayer

var in_anim = false

# clears everything and connects the dialog managers spoke signal to output_text
func _ready() -> void:
	text = ""
	name_label.text = ""
	
	DialogManager.spoke.connect(output_text)

# handles input to continue in dialog
func _unhandled_input(event: InputEvent) -> void:
	if DialogManager.speaking and event.is_action_pressed("advance_dialog"):
		if in_anim:
			dialog_anims.play("RESET")
			dialog_anims.advance(0)
			in_anim = false
		else:
			DialogManager.advance()
			get_viewport().set_input_as_handled()

# outputs the text to the dialog box, along with speaker name
func output_text(message, speaker: DialogCharacter = null, anim = null, anim_speed = 20):
	name_label.text = speaker.colored_name if speaker else ""
	text = message
	
	DialogManager.speech_history.append([name_label.text, message])
	
	dialog_anims.speed_scale = 1
	dialog_anims.play("RESET")
	dialog_anims.advance(0)
	
	if anim and dialog_anims.has_animation(anim):
		in_anim = true
		
		dialog_anims.speed_scale = 1000.0 * dialog_anims.get_animation(anim).length / (max(1, get_total_character_count()) * anim_speed)
		dialog_anims.play(anim)
		dialog_anims.advance(0)
		
		await dialog_anims.animation_finished
		in_anim = false
