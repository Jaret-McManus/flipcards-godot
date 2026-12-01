class_name StringUtils extends Node

static var clean_regex: RegEx


static func clean(dirty: String) -> String:
	var string: String = dirty.strip_edges()
	
	if not clean_regex:
		clean_regex = RegEx.new()
		clean_regex.compile("\\s{1,}")
		
	string = clean_regex.sub(string, " ", true)
	
	return string
