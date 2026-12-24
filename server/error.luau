-- Enumeration over custom errors.

const ERROR = table.freeze({
	UnknownCommand = 'There is no command "%s".',
	UnknownArgument = 'There is no argument "%s".',
	UnreadableType = 'The argument "%s" is a %s, which cannot be read from text.',
	InvalidArgument = 'Could not read "%s". Write arguments like size=(10, 20, 6) or id="/procedural/default_brick".',
	InvalidVector = 'Expected three whole numbers, such as (10, 20, 6), but got (%s).',
	OutOfRange = "Each number in (%s) has to be from %d to %d.",
	UnknownOrientation = 'Unknown orientation "%s".',
	UnknownBrick = 'Unknown brick id "%s".',
	UnsupportedSize = "The brick cannot be made that size.",
	NoPlayer = "There is no player to own the transaction.",
	NoOwner = "You have no owner ID, so you cannot place bricks.",
	NoCharacter = "You have to be spawned to have a position.",
	Blocked = "Something is in the way.",
	Untrusted = "You do not have permission to build there.",
	NotPlaced = "Could not place the brick. %s",
})

return ERROR