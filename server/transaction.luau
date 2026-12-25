const ERROR = require("../shared/error")
const TYPES = require("../shared/types")

-- Wraps a single `Transaction` so that it can be written as a method chain.
--
-- ```lua
--   TRANSACTION.new()
-- 		:Place(builder, position, orientation)
-- 		:Execute(player)
-- 		:Assert()
-- ```

--- Descriptions shown in the player's undo history.
const DESCRIPTION = table.freeze({
	BrickPlacement = "Brick Placement Operation",
})

--- Errors raised on a `Transaction:Place` failure.
local function assertPlaced(report: TransactionReport): ()
	assert(report.bricksBlocked == 0, ERROR.Blocked)
	assert(report.bricksUntrusted == 0, ERROR.Untrusted)
	assert(report.bricksPlaced > 0, ERROR.NotPlaced:format(table.concat(report.messages, " ")))
end

--- Starts a transaction.
local function new(): TYPES.PendingTransaction
	local transaction: Transaction = Transaction()
	return {
		Place = function(self: TYPES.PendingTransaction, builder: Builder, position: Vector3i, orientation: Orientation): TYPES.PendingTransaction
			transaction.description = DESCRIPTION.BrickPlacement
			transaction:Place(builder, position, orientation)
			return self
		end,
		Execute = function(_self: TYPES.PendingTransaction, player: Player): TYPES.ExecutedTransaction
			local report: TransactionReport = transaction:Execute(player)
			return {
				Assert = function(_self: TYPES.ExecutedTransaction): ()
					assertPlaced(report)
				end,
			}
		end,
	}
end

const TRANSACTION = table.freeze({
	new = new,
})

return TRANSACTION
