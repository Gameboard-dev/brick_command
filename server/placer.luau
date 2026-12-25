const BRICK = require("./brick")
const DEFAULTS = require("../shared/defaults")
const GRID = require("./grid")
const PARSER = require("../shared/parser")
const PLAYER = require("./player")
const RAYCASTER = require("./raycaster")
const SURFACE = require("./surface")
const TRANSACTION = require("./transaction")
const TYPES = require("../shared/types")

--- Starts a brick that belongs to a `Player`, from the arguments they typed.
local function newBrick(player: Player, arguments: TYPES.BrickArguments): TYPES.NewBrick
	return BRICK.new()
		:WithOwner(player.ownerId)
		:WithAsset(arguments.id)
		:WithSize(arguments.size)
		:WithColor(arguments.color)
end

--- Places a finished brick in the world as a `Player`, who can undo it.
local function place(player: Player, brick: TYPES.NewBrick): ()
	TRANSACTION.new()
		:Place(brick:Build())
		:Execute(player)
		:Assert()
end

--- Places a new brick at the position that a `Player` typed.
local function placeBrick(caller: Player?, args: string): ()
	-- Rejects the server console for simplicity. 
	-- Brick placements always use the `Transaction` system.
	const player: Player = PLAYER.isValid(caller) 
	const arguments = PARSER.read(args, DEFAULTS.BRICK_PLACEMENT)
	const brick = newBrick(player, arguments)
		:WithPosition(arguments.position)
		:WithOrientation(arguments.orientation)
	place(player, brick)
end

--- Places a new brick on the surface that a `Player` is looking at.
local function placeBrickAtAim(caller: Player?, args: string): ()
	const player, character = PLAYER.isValid(caller)
	const brick = newBrick(player, PARSER.read(args, DEFAULTS.BRICK_AT_AIM))
	const hit = RAYCASTER.findSurface(PLAYER.getAim(character))
	const grid = GRID.fromHit(hit)
	const position = SURFACE.getRestingPosition(hit, grid, brick:GetHalfSize())
	place(player, brick:WithGrid(grid):WithPosition(position))
end

const PLACER = table.freeze({
	placeBrick = placeBrick,
	placeBrickAtAim = placeBrickAtAim,
})

return PLACER
