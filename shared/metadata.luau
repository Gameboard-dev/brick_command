--- Matches the `modId` in `bundle.json`.
const MOD_ID = "brick_command"
--- What players type after `/`.
const COMMAND_NAME = "brick"
--- The unique ID that `./define` creates the command with, and `./server` finds it by.
const COMMAND_PATH = `{MOD_ID}:{COMMAND_NAME}`
--- Currently returns the `MOD_ID` and a single `COMMAND_NAME` and its `COMMAND_PATH`.
return table.freeze({
    MOD_ID = MOD_ID,
	COMMAND_NAME = COMMAND_NAME,
	COMMAND_ID = COMMAND_PATH,
})