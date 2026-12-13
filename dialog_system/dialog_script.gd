extends RefCounted
class_name DialogScript

func parse(script_str):
	var script = tokenize(script_str)
	var commands = []
	
	for command in script:
		if command.is_empty():
			continue
			
		match command["tokens"]:
			_:
				commands.append({
					"type": "say",
					"speaker": clean_quotes(command["tokens"][0]),
					"message": clean_quotes(command["tokens"][1])
				})
	
	return commands

func tokenize(script_str):
	var script = []
	var regex = RegEx.create_from_string(r'(?:[^\s"]+|"(?:\\.|[^"\\])*")+')
	
	var line_i = 1
	for line in script_str.split("\n", false):
		var tokens = []
		
		for result in regex.search_all(line):
			tokens.append(result.get_string())
			
		if not tokens.is_empty():
			script.append({"line": line_i, "tokens": tokens})
		
		line_i += 1
	
	return script

func clean_quotes(text):
	if text.begins_with('"') and text.ends_with('"'):
		text = text.trim_prefix('"').trim_suffix('"').c_unescape()
	return text
