const ERROR = require("../shared/error")
const PATTERN = require("../shared/pattern")
const _PERMISSION = require("../shared/permission")

--- Asserts that a `Player` `Character` exists
--- and is assigned a `Player:ownerId`.
local function isValid(p: Player?): (Player, Character)
	assert(p, ERROR.NoPlayer)
	assert(p.character, ERROR.NoCharacter)
	assert(p.ownerId > 0, ERROR.NoOwner)
	return p, p.character
end

--- Sends an error message to a `Player`, without its location in the code.
local function SendMessage(p: Player, message: string): ()
	local cleaned = (message:gsub(PATTERN.CODE_LOCATION, ""))
	p:Message(cleaned)
end

--- Returns where a `Player` is, in the grid units that bricks are placed with (`10 = 1 stud`, `4 = 1 plate`).
local function getPosition(p: Player): Vector3i
	const character = assert(p.character, ERROR.NotSpawned:format(p.displayName))
	const grid = assert(Game.globalGrid, ERROR.NoGrid)
	return grid:ToLocal(character.position):Round()
end

const PLAYER = table.freeze({
	isValid = isValid,
	SendMessage = SendMessage,
	getPosition = getPosition,
})

return PLAYER
