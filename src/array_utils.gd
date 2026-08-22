class_name ArrayUtils
extends Object


@warning_ignore_start("UNTYPED_DECLARATION", "UNSAFE_METHOD_ACCESS", "UNSAFE_PROPERTY_ACCESS")
static func to_json(data: Array) -> Array:
	return data.map(
		func(item):
			return item.to_json(),
	)


static func from_json(data: Array, model: Variant, output: Array) -> void:
	if model == null:
		for item in data:
			output.append(item)
		return

	var adapter: Object = model.get("Adapter")

	if adapter and adapter.has_method("api"):
		for item in data:
			output.append(model.new(adapter.call("api", item)))
		return

	for item in data:
		output.append(model.new(item))


static func find_one(arr: Array, predicate: Callable) -> Variant:
	for item in arr:
		if predicate.call(item):
			return item

	return null


static func contains(arr: Array, predicate: Callable) -> bool:
	for item in arr:
		if predicate.call(item):
			return true

	return false


static func assign(arr: Array, output: Array, predicate := Callable()) -> void:
	if not predicate.is_valid():
		for item in arr:
			output.append(item)
		return

	for item in arr:
		output.append(predicate.call(item))


static func pop_one(arr: Array, predicate := Callable()) -> Variant:
	return arr.pop_at(arr.find_custom(predicate))

@warning_ignore_restore("UNTYPED_DECLARATION", "UNSAFE_METHOD_ACCESS", "UNSAFE_PROPERTY_ACCESS")
