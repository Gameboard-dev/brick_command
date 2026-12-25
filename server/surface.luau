-- A brick's position is its center. 
-- 
-- Placed exactly where a ray hits, half of the brick would be inside the 
-- surface, so it has to move out until it touches:
--
--        ┌─────────┐
--        │    •    │  <- the center of the brick
--   ═════╧═════════╧═════  <- where the ray hit

--- Returns the distance from the center of a brick to its edge, in a direction.
--- Straight up, that is half of its height. Diagonally, it is a mix of its half sizes.
local function getDistanceToEdge(halfSize: Vector3i, direction: Vector3): number
	return halfSize.x * math.abs(direction.x)
		+ halfSize.y * math.abs(direction.y)
		+ halfSize.z * math.abs(direction.z)
end

--- Returns where the center of a brick has to be for it to rest on what a ray has hit.
--- @param grid     | The grid the brick will be on. The result is a position on it.
--- @param halfSize | Half of the brick's length, width and height.
local function getRestingPosition(hit: TraceHit, grid: Grid, halfSize: Vector3i): Vector3i
	const surface = grid:ToLocal(hit.position)
	const outwards = grid:ToLocalVector(hit.normal):Normalized() -- Points straight out of the surface.
	const center = surface + outwards * getDistanceToEdge(halfSize, outwards)
	-- Bricks need whole numbers. The 0.4 makes most of them round out of the surface instead of into it.
	return (center + outwards * 0.4):Round()
end

const SURFACE = table.freeze({
	getRestingPosition = getRestingPosition,
})

return SURFACE
