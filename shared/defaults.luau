-- The arguments of each command, with the value each one has when a player leaves it off.
-- `./server` reads commands with them, and `./define` shows them in the help text.
--
-- `./define` has no `Vector3i`, `ByteColor` or `Enum`, so there each value is
-- plain data instead, which `toHelp` in `./parser.luau` can write as text.

local function vector(x: number, y: number, z: number): Vector3i
	return if Vector3i then Vector3i(x, y, z) else { x, y, z } :: any
end

local function color(r: number, g: number, b: number): ByteColor
	return if ByteColor then ByteColor(r, g, b) else { r, g, b } :: any
end

local function orientation(name: string): Orientation
	return if Enum then (Enum.Orientation :: any)[name] else name :: any
end

--- The arguments that every command which places a brick has.
const BRICK = table.freeze({
	id = "/procedural/default_brick",
	size = vector(0, 0, 0),
	color = color(255, 255, 255),
	orientation = orientation("Z_Positive_0"),
})

const DEFAULTS = table.freeze({
	--- The arguments of `/brick`.
	BRICK_PLACEMENT = table.freeze({
		position = vector(0, 0, 0),
		id = BRICK.id,
		size = BRICK.size,
		color = BRICK.color,
		orientation = BRICK.orientation,
	}),
	--- The arguments of `/brickAtAim`.
	BRICK_AT_AIM = BRICK,
	--- The arguments of `/getPlayerPosition`.
	GET_PLAYER_POSITION = table.freeze({
		player = "",
	}),
})

return DEFAULTS
