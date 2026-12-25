const TYPE = require("./types")

--- Matches the `modId` in `bundle.json`.
const MOD_ID = "brick_command"

--- @param name | What players type after `/`. Capital letters make no difference.
local function newCommand(name: string): TYPE.CommandMetadata
	return table.freeze({
		NAME = name,
		ID = `{MOD_ID}:{name:lower()}`, -- The game only allows lowercase IDs.
	})
end

--- The ID and Name of every command the mod has.
const COMMANDS = table.freeze({
	Brick = newCommand("brick"),
	BrickAtAim = newCommand("brickAtAim"),
	GetPlayerPosition = newCommand("getPlayerPosition"),
})

return {
	MOD_ID = MOD_ID,
	COMMANDS = COMMANDS
}
