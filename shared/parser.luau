-- Reads the arguments typed after a command, such as `size=(10, 20, 6) id="/procedural/default_brick"`,
-- and turns the text of each one into a value. Also writes arguments that way, for the help text.

const ERROR = require("./error")
const PATTERN = require("./pattern")

-- Ranges for equivalent Rust i32 and u32 types.
const I32_MIN = -2 ^ 31; const I32_MAX = 2 ^ 31 - 1
const U8_MIN = 0; const U8_MAX = 2 ^ 8 - 1
const RGB_MIN = U8_MIN; const RGB_MAX = U8_MAX

--- Reads three whole numbers separated by commas, such as `10, 20, 6`, that are each from `min` to `max`.
local function toIntegers(input: string, min: number, max: number): (number, number, number)
	const numbers: { number } = {}
	for _, part in input:split(",") do
		const number = assert(tonumber(part), ERROR.InvalidVector:format(input))
		assert(number % 1 == 0, ERROR.InvalidVector:format(input))
		assert(number >= min, ERROR.OutOfRange:format(input, min, max))
		assert(number <= max, ERROR.OutOfRange:format(input, min, max))
		table.insert(numbers, number)
	end
	assert(#numbers == 3, ERROR.InvalidVector:format(input))
	return numbers[1], numbers[2], numbers[3]
end

--- Reads three 32-bit integers.
local function toVector(input: string): Vector3i
	return Vector3i(toIntegers(input, I32_MIN, I32_MAX))
end

--- Reads red, green and blue, from 0 to 255 u8 range.
local function toColor(input: string): ByteColor
	return ByteColor(toIntegers(input, RGB_MIN, RGB_MAX))
end

--- Finds an orientation by name, such as `Z_Positive_90`.
local function toOrientation(id: string): Orientation
	return assert((Enum.Orientation :: any)[id], ERROR.UnknownOrientation:format(id))
end

--- What turns the text of an argument into a value, by the type of its default.
--- This is a function because `./define` has no `Vector3i`, `ByteColor` or `Enum`.
local function getReaders(): { [string]: (input: string) -> any }
	return {
		[typeof("")] = tostring,
		[typeof(Vector3i.zero)] = toVector,
		[typeof(ByteColor.white)] = toColor,
		[typeof(Enum.Orientation.Z_Positive_0)] = toOrientation,
	}
end

--- Reads arguments typed in any order. Any that are left off keep their default.
--- @param defaults | The default for every argument the command has, by name. Each argument is read as the type of its default.
local function read<Arguments>(input: string, defaults: Arguments): Arguments
	const arguments = table.clone(defaults :: any)
	const readers = getReaders()
	local unread = input
	for _, pattern in { PATTERN.QUOTED_ARGUMENT, PATTERN.BRACKETED_ARGUMENT } do
		for name, value in unread:gmatch(pattern) do
			const default = assert(arguments[name], ERROR.UnknownArgument:format(name))
			const reader = assert(readers[typeof(default)], ERROR.UnreadableType:format(name, typeof(default)))
			arguments[name] = reader(value)
		end
		unread = unread:gsub(pattern, "")
	end
	assert(
		unread:gsub(PATTERN.SPACED_COMMA_SEPARATOR, "") == "", 
		ERROR.InvalidArgument:format(unread)
	)
	return arguments
end

--- Writes arguments the way players write them
--- such as `size=(10, 20, 6)` each on its own line 
--- in ascending order.
local function toHelp(arguments: { [string]: string | { number } }): string
	const lines: { string } = {}
	for name, value in arguments do
		const text = if type(value) == "table" then `({table.concat(value, ", ")})` else `"{value}"`
		table.insert(lines, `      {name}={text}`)
	end
	table.sort(lines)
	return table.concat(lines, "\n")
end

const PARSER = table.freeze({
	read = read,
	toHelp = toHelp,
})

return PARSER
