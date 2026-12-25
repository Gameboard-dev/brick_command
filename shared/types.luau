-- Every type the mod declares.

--- Every key of `PERMISSIONS` in `./shared/permission.luau`. 
export type PermissionName = "PlaceBricks"

--- How a command is named.
export type CommandMetadata = {
	--- What players type after `/`.
	read NAME: string,
	--- The unique ID that `./define` creates the command with, and `./server` finds it by.
	read ID: string,
}

--- Runs when a command is used. `caller` is `nil` for the server console, and `arguments` is the text after the command's name.
export type CommandHandler = (caller: Player?, arguments: string) -> ()

--- The arguments that every command which places a brick has.
export type BrickArguments = {
	read id: string,
	read size: Vector3i,
	read color: ByteColor,
	read orientation: Orientation,
}

--- Sets up `Builder` as a method chain, ending with `NewBrick:Build`.
export type NewBrick = {
	--- Sets the `Player` who owns the brick.
	WithOwner: (self: NewBrick, ownerId: OwnerId) -> NewBrick,
	--- Resets the size, so it has to come before `NewBrick:WithSize`.
	WithAsset: (self: NewBrick, id: string) -> NewBrick,
	--- In microbricks. Zero keeps the brick's default size.
	WithSize: (self: NewBrick, size: Vector3i) -> NewBrick,
	--- Specify an sRGB `ByteColor` the brick will use.
	WithColor: (self: NewBrick, color: ByteColor) -> NewBrick,
	--- The center of the brick, in grid units (`10 = 1 stud`, `4 = 1 plate`) or the grid origin.
	WithPosition: (self: NewBrick, position: Vector3i) -> NewBrick,
	--- One of 24 orthogonal orientations of the cube: 6 directions it can face (`X`, `Y` or `Z`, `Positive` or `Negative`), each with 4 90-degree turns (`0`, `90`, `180` or `270` degrees).
	WithOrientation: (self: NewBrick, orientation: Orientation) -> NewBrick,
	--- The grid the brick will be on. Without it, that is the world's global grid.
	WithGrid: (self: NewBrick, grid: Grid) -> NewBrick,
	--- Returns the distance from the center of the brick to its faces, in grid units, once it is turned.
	--- It has to come after `NewBrick:WithSize` and `NewBrick:WithOrientation`.
	GetHalfSize: (self: NewBrick) -> Vector3i,
	--- Returns what `Transaction:Place` takes: the finished `Builder`, the position and the orientation.
	Build: (self: NewBrick) -> (Builder, Vector3i, Orientation),
}

--- A pending `Transaction` that is still being put together. 
export type PendingTransaction = {
	--- `PendingTransaction:Place` can be called several times.
	Place: (self: PendingTransaction, builder: Builder, position: Vector3i, orientation: Orientation) -> PendingTransaction,
	Execute: (self: PendingTransaction, player: Player) -> ExecutedTransaction,
}

--- A `Transaction` that has been executed.
export type ExecutedTransaction = {
	--- Raises an error if the transaction failed.
	Assert: (self: ExecutedTransaction) -> (),
}

-- A module has to return one value. Types are not part of it.
return {}
