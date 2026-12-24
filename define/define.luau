const METADATA = require("../shared/metadata")
const PERMISSION = require("../shared/permission")

--- Shown by `/help`.
const BRICK_HELP = table.concat({
	"Place a new brick.",
	` /{METADATA.COMMAND_NAME}`,
	'      position=(0, 0, 0)',
	'      id="/procedural/default_brick"',
	"      size=(10, 20, 6)",
	"      color=(255, 0, 0)",
	'      orientation="Z_Positive_90"',
}, "\n")

--- Typed here because the type checker can't compare permissions inside `Define`.
const PLACE_BRICKS: Permission = PERMISSION.PlaceBricks

Content.ChatCommand.Define(METADATA.COMMAND_ID, {
	name = METADATA.COMMAND_NAME,
	description = BRICK_HELP,
	permissions = { PLACE_BRICKS },
	rawArgs = true, -- Read by `./server/parser.luau`.
})
