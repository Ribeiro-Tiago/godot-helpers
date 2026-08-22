class_name Async
extends Object


class Awaitable:
	signal finish


static func fn(cb: Callable, ... args: Array) -> Signal:
	var awaitable: Awaitable = Awaitable.new()
	(func() -> void:
		await cb.callv(args)
		awaitable.finish.emit()
	).call_deferred()

	return awaitable.finish


static func fns(items: Array[Array]) -> Awaitable:
	var awaitable: Awaitable = Awaitable.new()
	var state: Dictionary[String, int] = { "processed": 0 }

	for item in items:
		var cb := item[0] as Callable
		var args := item[1] as Array

		(func() -> void:
			await Async.fn.callv([cb] + args)
			state.processed += 1
			if state.processed == items.size():
				awaitable.finish.emit()
		).call_deferred()

	return awaitable


static func defer(functions: Array[Callable]) -> void:
	Async.fn(
		func() -> void:
			for cb in functions:
				cb.call(),
	)


static func deferv(functions: Array[Array]) -> void:
	Async.fn(
		func() -> void:
			for item in functions:
				if item.size() == 1:
					(item[0] as Callable).call()
				else:
					(item[0] as Callable).callv(item[1] as Array),
	)
