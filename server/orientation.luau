-- An `Orientation` is named after the axis that the top of the brick points along,
-- the way it points along it, and how far the brick is spun around it, such as `X_Negative_90`.

--- Returns the half size that a brick has once it is turned. Standing a long brick on its end makes it tall.
--- The docs do not say which sides trade places. These were measured in Brickadia EA4 (CL18384).
local function turn(halfSize: Vector3i, orientation: Orientation): Vector3i
	const parts = orientation.name:split("_")
	const axis = parts[1]
	const angle = parts[3]
	const isQuarterTurn = angle == "90" or angle == "270"
	const spun = if isQuarterTurn then Vector3i(halfSize.y, halfSize.x, halfSize.z) else halfSize
	if axis == "X" then
		return Vector3i(spun.z, spun.y, spun.x)
	end
	if axis == "Y" then
		return Vector3i(spun.y, spun.z, spun.x)
	end
	return spun -- The top points up or down, so the brick is as tall as before.
end

const ORIENTATION = table.freeze({
	turn = turn,
})

return ORIENTATION
