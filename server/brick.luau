const ERROR = require("../shared/error")
const ORIENTATION = require("./orientation")
const PATTERN = require("../shared/pattern")
const TYPES = require("../shared/types")

--- Finds a `BrickAsset` by ID. One that starts with `/` is one of the game's own bricks.
local function getBrickAsset(id: string): BrickAsset
	return assert(Content.BrickAsset.Get((id:gsub(PATTERN.LEADING_SLASH, "base:bricks/"))), ERROR.UnknownBrick:format(id))
end

--- Returns a method chain `NewBrick` ending with `NewBrick:Build`.
local function newBrick(): TYPES.NewBrick
	local brick: Builder = Builder()
	local brickPosition: Vector3i = Vector3i.zero
	local brickOrientation: Orientation = Enum.Orientation.Z_Positive_0
	return {
		WithOwner = function(self: TYPES.NewBrick, ownerId: OwnerId): TYPES.NewBrick
			brick.ownerId = ownerId
			return self
		end,

		WithAsset = function(self: TYPES.NewBrick, id: string): TYPES.NewBrick
			brick.asset = getBrickAsset(id)
			return self
		end,

		WithSize = function(self: TYPES.NewBrick, size: Vector3i): TYPES.NewBrick
			brick.size = size -- As of Brickadia EA4 (CL18384) the game will ignore an invalid resize.
			assert(size == Vector3i.zero or brick.size == size, ERROR.UnsupportedSize)
			return self
		end,

		WithColor = function(self: TYPES.NewBrick, color: ByteColor): TYPES.NewBrick
			brick.color = color
			return self
		end,

		WithPosition = function(self: TYPES.NewBrick, position: Vector3i): TYPES.NewBrick
			brickPosition = position
			return self
		end,

		WithOrientation = function(self: TYPES.NewBrick, orientation: Orientation): TYPES.NewBrick
			brickOrientation = orientation
			return self
		end,

		WithGrid = function(self: TYPES.NewBrick, grid: Grid): TYPES.NewBrick
			brick.grid = grid
			return self
		end,

		GetHalfSize = function(_self: TYPES.NewBrick): Vector3i
			const brickType = assert(brick.type, ERROR.NoBrickType)
			return ORIENTATION.turn(brickType.halfSize, brickOrientation)
		end,

		Build = function(_self: TYPES.NewBrick): (Builder, Vector3i, Orientation)
			return brick, brickPosition, brickOrientation
		end,
	}
end

const BRICK = table.freeze({
	new = newBrick,
})

return BRICK
