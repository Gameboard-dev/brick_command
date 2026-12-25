const ERROR = require("../shared/error")

--- Returns the world's global brick grid. Bricks can be on other grids.
local function getGlobal(): Grid
	return assert(Game.globalGrid, ERROR.NoGrid)
end

--- Returns the grid that a brick has to be on to join what a ray has hit.
local function fromHit(hit: TraceHit): Grid
	if hit.brick then
		return hit.brick.grid
	end
	if hit.terrain then
		return hit.terrain.buildGrid or getGlobal()
	end
	return getGlobal() -- The ground.
end

const GRID = table.freeze({
	getGlobal = getGlobal,
	fromHit = fromHit,
})

return GRID
