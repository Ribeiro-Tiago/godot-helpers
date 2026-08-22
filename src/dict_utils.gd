class_name DictUtils
extends Object


static func copy(data: Dictionary, output: Dictionary) -> void:
	for key: String in data:
		output[key] = data[key]


static func to_obj_array(data: Dictionary, model: Object, output: Array) -> void:
	for key: String in data:
		@warning_ignore("UNSAFE_METHOD_ACCESS")
		output.append(model.new(key, data[key]))
