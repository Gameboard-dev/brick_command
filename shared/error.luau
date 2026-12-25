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
	NoBrickType = "The brick has no size, as it has no brick id yet.",
	UnsupportedSize = "The brick cannot be made that size.",
	NoPlayer = "There is no player or the player is absent.",
	NoOwner = "You have no owner ID, so you cannot place bricks.",
	NoCharacter = "You have to be spawned in to use this command.",
	UnknownPlayer = 'There is no player called "%s" on the server.',
	NotSpawned = "%s has not spawned, so they have no position.",
	NoGrid = "The world has no grid to place bricks on.",
	NoSurface = "The raycast found no surface.",
	Blocked = "Something is in the way.",
	Untrusted = "You do not have permission to build there.",
	NotPlaced = "Could not place the brick. %s",
})

return ERROR