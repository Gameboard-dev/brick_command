const ERROR = require("./error")
const PATTERN = require("./pattern")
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
	p:Message((message:gsub(PATTERN.CODE_LOCATION, "")))
end

--- Returns the coordinates of a `Character`.
local function getPosition(c: Character): Vector3
	return c.position
end

const PLAYER = table.freeze({
	isValid = isValid,
	SendMessage = SendMessage,
	getPosition = getPosition,
})

return PLAYER
