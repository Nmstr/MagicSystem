class_name Result
extends RefCounted

var success: bool
var error_code: String
var error_data: Dictionary

static func ok() -> Result:
	var result = Result.new()
	result.success = true
	return result

static func fail(
		code: String,
		data: Dictionary = {}
		) -> Result:
	var result = Result.new()
	result.success = false
	result.error_code = code
	result.error_data = data
	return result


