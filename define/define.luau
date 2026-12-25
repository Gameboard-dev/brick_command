const DEFAULTS = require("../shared/defaults")
const METADATA = require("../shared/metadata")
const PARSER = require("../shared/parser")
const PERMISSION = require("../shared/permission")

--- Shown by `/help`.
const BRICK_HELP = table.concat({
	"Place a new brick. Anything you leave off has the value shown here.",
	` /{METADATA.COMMANDS.Brick.NAME}`,
	PARSER.toHelp(DEFAULTS.BRICK_PLACEMENT :: any),
}, "\n")

Content.ChatCommand.Define(METADATA.COMMANDS.Brick.ID, {
	name = METADATA.COMMANDS.Brick.NAME,
	description = BRICK_HELP,
	permissions = { PERMISSION.PlaceBricks :: Permission },
	rawArgs = true, -- Read by `./shared/parser.luau`.
})

--- Shown by `/help`.
const BRICK_AT_AIM_HELP = table.concat({
	"Place a new brick where you are looking. Anything you leave off has the value shown here.",
	` /{METADATA.COMMANDS.BrickAtAim.NAME}`,
	PARSER.toHelp(DEFAULTS.BRICK_AT_AIM :: any),
}, "\n")

Content.ChatCommand.Define(METADATA.COMMANDS.BrickAtAim.ID, {
	name = METADATA.COMMANDS.BrickAtAim.NAME,
	description = BRICK_AT_AIM_HELP,
	permissions = { PERMISSION.PlaceBricks :: Permission },
	rawArgs = true, -- Read by `./shared/parser.luau`.
})

--- Shown by `/help`.
const GET_PLAYER_POSITION_HELP = table.concat({
	`Show where you are, or where another player is.`,
	` /{METADATA.COMMANDS.GetPlayerPosition.NAME} player="Name"`,
}, "\n")

Content.ChatCommand.Define(METADATA.COMMANDS.GetPlayerPosition.ID, {
	name = METADATA.COMMANDS.GetPlayerPosition.NAME,
	description = GET_PLAYER_POSITION_HELP,
	rawArgs = true, -- Read by `./shared/parser.luau`.
})
