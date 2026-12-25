const BRICK = require("./brick")
const DEFAULTS = require("../shared/defaults")
const PARSER = require("../shared/parser")
const PLAYER = require("./player")
const TRANSACTION = require("./transaction")

--- Places a new brick in the world as a `Player` using `Transaction:Place`.
local function placeBrick(caller: Player?, args: string): ()
	-- Rejects the server console for simplicity. 
	-- Brick placements always use the `Transaction` system.
	const player: Player = PLAYER.isValid(caller) 
	const brick = PARSER.read(args, DEFAULTS.BRICK_PLACEMENT)
	TRANSACTION.new()
		:Place(
			BRICK.new()
				:WithOwner(player.ownerId)
				:WithAsset(brick.id)
				:WithSize(brick.size)
				:WithColor(brick.color)
				:WithPosition(brick.position)
				:WithOrientation(brick.orientation)
				:Build()
		)
		:Execute(player)
		:Assert()
end

const PLACER = table.freeze({
	placeBrick = placeBrick,
})

return PLACER
