extends Node

signal spoke(message, speaker: DialogCharacter, anim, anim_speed)
signal showed(texture, pos, on_shelf, clear)
signal set_bg(texture, anim, anim_speed)
signal hid(pos)
signal played_sound(audio, volume, pitch)
signal opened_choice(options)
signal opened_input(prompt)
signal selected(choice)

signal bg_finished
signal advanced
signal finished

var speaking = false
var playing = false

var insert_index = -1

var all_characters = []
var commands = []

var speech_history = []

var def_anim = null
var def_anim_speed = 1

# adds a command to queue
func enqueue(command: Callable):
	if insert_index >= 0:
		commands.insert(insert_index, command)
		insert_index += 1
	else:
		commands.append(command)

func insert_commands(callback: Callable):
	insert_index = 0
	callback.call()
	insert_index = -1

# executes queued commands
func play():
	if playing:
		return
	
	playing = true
	await get_tree().process_frame
	
	while not commands.is_empty():
		var command = commands.pop_front()
		
		await command.call()
	
	playing = false
	finished.emit()

# displays a message
func say(message, speaker: DialogCharacter = null, wait_for_advance = true,  anim = null, anim_speed = null):
	if not anim:
		anim = def_anim
	if not anim_speed:
		anim_speed = def_anim_speed
	
	if message is Callable:
		message = message.call()
	
	speaking = true
	spoke.emit(message, speaker, anim, anim_speed)
	
	if wait_for_advance:
		await advanced

# show texture at
func show(texture, pos, on_shelf, clear):
	showed.emit(texture, pos, on_shelf, clear)

# hide (at pos)
func hide(pos):
	hid.emit(pos)

# sets bg texture
func set_background(texture, anim = null, anim_speed = 1):
	set_bg.emit.call_deferred(texture, anim, anim_speed)
	await bg_finished

func play_sound(audio, volume, pitch):
	played_sound.emit(audio, volume, pitch)

func choice(options):
	speaking = false
	opened_choice.emit(options)
	
	return await selected

func input(placeholder = ""):
	speaking = false
	opened_input.emit(placeholder)
	
	return await selected

func _wait(time):
	await get_tree().create_timer(time).timeout

# advances dialogue
func advance():
	if speaking:
		speaking = false
		advanced.emit()

func print_history():
	var text = ""
	
	for speech in speech_history:
		text += speech[0] + "\n" + speech[1] + "\n\n"
	
	print_rich(text)
