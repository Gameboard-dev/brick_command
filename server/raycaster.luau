const ERROR = require("../shared/error")

--- In our case the ray passes through players and dropped items
--- only hitting bricks, the ground and the terrain.
const RAY_TARGETS = Enum.TraceTarget.Brick + Enum.TraceTarget.WorldStatic

--- Returns the surface raycast onto with `RAY_TARGETS` that is in a specific 
--- direction to the starting position.
local function findSurface(origin: Vector3, direction: Vector3): TraceHit
	return assert(
		Game.Raycast(origin, direction, nil, nil, RAY_TARGETS),
		ERROR.NoSurface
	)
end

const RAYCASTER = table.freeze({
	findSurface = findSurface,
})

return RAYCASTER
