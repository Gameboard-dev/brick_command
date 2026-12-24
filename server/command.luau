const ERROR = require("./error")
const METADATA = require("../shared/metadata")
const PLACER = require("./placer")
const PLAYER = require("./player")
const TYPE = require("../shared/types")

--- What each command does, by its ID.
const COMMANDS: { [string]: TYPE.CommandHandler } = {
	[METADATA.COMMAND_ID] = PLACER.placeBrick,
}

local function getCommand(id: string): ChatCommandType
	return assert(Content.ChatCommand.Get(id), ERROR.UnknownCommand:format(id))
end

--- Shows an error to whoever used the command: a `Player`, or `nil` for the server console.
local function sendError(caller: Player?, message: string): ()
	if caller then -- chat
		PLAYER.SendMessage(caller, message)
	else -- console
		error(message, 0)
	end
end

local function invokeCommand(handler: TYPE.CommandHandler, event: ChatCommandCalledEvent): ()
	const success, errorObj = pcall(handler, event.player, event.rawArgs)
	if not success then sendError(event.player, tostring(errorObj)) end
end

--- Runs `handler` every time the command is used.
--- @param id      | The command's ID in `./shared/metadata.luau`.
--- @param handler | What the command does. It can stop with an error at any time.
local function registerCommand(id: string, handler: TYPE.CommandHandler): ()
	getCommand(id).Called:Observe(function(event)
		invokeCommand(handler, event)
	end)
end

--- Registers every command in `COMMANDS`.
local function registerAll(): ()
	for id, handler in COMMANDS do
		registerCommand(id, handler)
	end
end

const COMMAND = table.freeze({
	registerAll = registerAll,
})

return COMMAND
