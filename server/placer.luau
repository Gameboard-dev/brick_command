const BRICK = require("./brick")
const PARSER = require("./parser")
const PLAYER = require("./player")
const TRANSACTION = require("./transaction")

--- Every argument of `/brick`, with the value it has when a player leaves it off.
const DEFAULT = {
	position = Vector3i.zero,
	id = "/procedural/default_brick",
	size = Vector3i.zero, -- The brick's normal size.
	color = ByteColor.white,
	orientation = Enum.Orientation.Z_Positive_0,
}

--- Places a new brick in the world as a `Player` using `Transaction:Place`.
local function placeBrick(caller: Player?, args: string): ()
	const player: Player = PLAYER.isValid(caller) -- Rejects the server console.
	const brick = PARSER.read(args, DEFAULT)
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
