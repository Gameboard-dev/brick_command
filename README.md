# Brick Command

A mod for [Brickadia](https://brickadia.com) that adds a chat command that places a single brick, one that places it where you are looking, and one that shows where a player is. Made for Brickadia EA4 (CL18384).

## Installation

1. Add into `%LOCALAPPDATA%\Brickadia\Saved\Mods\brick_command`.
2. Make sure that the mod is enabled in a Brickadia World.

## Usage

```
/brick position=(0, 0, 80) id="/procedural/default_brick" size=(10, 20, 6) color=(255, 0, 0) orientation="Z_Positive_90"
```

Every argument is optional, and they can be in any order.

| Argument      | Description                                                                  | Default                       |
| ------------- | ---------------------------------------------------------------------------- | ----------------------------- |
| `position`    | The center of the brick, in grid units (10 = 1 stud, 4 = 1 plate)            | `(0, 0, 0)`                   |
| `id`          | A brick, such as `"my_mod:my_brick"`. `/` is short for `base:bricks/`        | `"/procedural/default_brick"` |
| `size`        | In microbricks (5 = 1 stud, 2 = 1 plate). Zero means the brick's normal size | `(0, 0, 0)`                   |
| `color`       | Red, green and blue, from 0 to 255                                           | `(255, 255, 255)`             |
| `orientation` | One of 24, such as `"X_Negative_90"`                                         | `"Z_Positive_0"`              |

You need permission to place bricks (`BR.Permission.Building.Placer.PlaceBricks`). The command can't be issued from the server console.

If the brick cannot be placed, a message that only you can see tells you why.

```
/brickAtAim
/brickAtAim size=(10, 20, 6) color=(255, 0, 0) orientation="X_Positive_0"
```

Places a brick on the brick, ground or terrain that you are looking at. If that is a brick on a separate grid, such as a vehicle, the new brick joins that grid. It has every argument of `/brick` except `position`, and needs the same permission.

```
/getPlayerPosition
/getPlayerPosition player="Name"
```

Shows where you are, or where another player is, such as `Name is at position=(120, -40, 16)`. The position can be copied into `/brick`. Part of a name is enough, and anyone can use this command.

## Development

| File                      | What it does                           |
| ------------------------- | -------------------------------------- |
| `shared/metadata.luau`    | Has the name and ID of each command.   |
| `shared/defaults.luau`    | Has the default arguments of commands. |
| `shared/types.luau`       | Has every type the mod declares.       |
| `shared/permission.luau`  | Has the permissions commands need.     |
| `shared/parser.luau`      | Reads the arguments a player types.    |
| `shared/pattern.luau`     | Has every string pattern.              |
| `shared/error.luau`       | Has error messages.                    |
| `define/define.luau`      | Defines the commands and their help.   |
| `server/server.luau`      | Starts the mod.                        |
| `server/commands.luau`    | Lists what each command does.          |
| `server/player.luau`      | Handles Player methods.                |
| `server/grid.luau`        | Finds the grid that bricks are on.     |
| `server/raycaster.luau`   | Finds the surface a player looks at.   |
| `server/surface.luau`     | Rests a brick on a surface.            |
| `server/orientation.luau` | Works out the size of a turned brick.  |
| `server/brick.luau`       | Creates a new brick.                   |
| `server/placer.luau`      | Places the brick                       |
| `server/locator.luau`     | Tells players where a player is.       |
| `server/transaction.luau` | Wraps the Transaction system.          |

After changing a file, run `br.Content.Reload` in the game's console.

### Adding a command

1. Add its name to `COMMANDS` in `shared/metadata.luau`.
2. Define it in `define/define.luau`, with an example in its help text.
3. Add its arguments and their defaults to `shared/defaults.luau`, and write its handler in `./server`. For an argument of a new type, add a reader to `getReaders` in `shared/parser.luau`.
4. Add its handler to `COMMAND_HANDLERS` in `server/commands.luau`:

```luau
const COMMAND_HANDLERS: { [string]: TYPE.CommandHandler } = {
	[METADATA.COMMANDS.Brick.ID] = PLACER.placeBrick,
	[METADATA.COMMANDS.MyCommand.ID] = MODULE.myFunction,
}
```

5. Reload the world. `br.Content.Reload` can't add or remove commands.

Set `rawArgs = true` in its definition. The function gets the player, or `nil` if the server console used the command, and the text typed after the command, which `PARSER.read` can read. If the command needs a player, start with `PLAYER.isValid`.

To stop the command and tell the player why, use `assert` with a message from `shared/error.luau`.

### Translations

The mod is only in English right now.

To make text strings translatable, wrap them in `LOCTEXT` e.g.,

```luau
description = LOCTEXT("brick_desc", "Places a brick"),
```

where `"brick_desc"` is a key that links the text to its translations in `locale/`. It can be any key that is unique.

An optional value can be specified in LOCTEXT to fall back to where no translation is available for the game's language setting.

Then run this in the game's console to create the files `locale/de.json` and `locale/fr.json` :

```
br.Content.GenerateLocale brick_command de fr
```

Fill in the translations in each of those files.
