class_name Utils
extends RefCounted


static func hash_string(string: String) -> String:
	var ctx = HashingContext.new()
	ctx.start(HashingContext.HASH_SHA256)
	ctx.update(string.to_utf8_buffer())
	var result = ctx.finish()
	var hashed_string = result.hex_encode()
	return hashed_string
