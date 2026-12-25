const DEFAULTS = require("../shared/defaults")
const ERROR = require("../shared/error")
const PARSER = require("../shared/parser")
const PLAYER = require("./player")

--- Finds a player by name, or part of one. Without a name, that is whoever used the command.
local function findPlayer(caller: Player?, name: string): Player
	if name == "" then return assert(caller, ERROR.NoPlayer) end
	return assert(Game.FindPlayerByName(name), ERROR.UnknownPlayer:format(name))
end

--- Tells whoever used the command where a player is.
local function sendPosition(caller: Player?, args: string): ()
	const player = findPlayer(caller, PARSER.read(args, DEFAULTS.GET_PLAYER_POSITION).player)
	const position = PLAYER.getPosition(player)
	const message = `{player.displayName} is at position=({position.x}, {position.y}, {position.z})`
	if caller then
		caller:Message(message)
	else -- The server console.
		print(message)
	end
end

const LOCATOR = table.freeze({
	sendPosition = sendPosition,
})

return LOCATOR
