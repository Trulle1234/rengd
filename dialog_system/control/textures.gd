extends Control

# hide all charachter texture slots
func _ready() -> void:
	for c_tex in get_children():
		c_tex.hide()
		c_tex.position.y = 318
	
	DialogManager.showed.connect(set_texture)
	DialogManager.hid.connect(hide_texture)

# hides all slots and sets a new one
func set_texture(texture, pos, on_shelf = false, clear = true):
	var c_texs = get_children()
	
	if clear:
		for c_tex in c_texs:
			c_tex.hide()
	
	var slot = c_texs[pos]
	
	slot.texture = texture
	slot.offset_top = -330 if on_shelf else -105
	slot.offset_bottom = 0 if on_shelf else 225
	
	slot.show()

# hides slot or all slots
func hide_texture(pos):
	var c_texs = get_children()
	
	if pos is int:
		c_texs[pos].hide()
	else:
		for c_tex in c_texs:
			c_tex.hide()
