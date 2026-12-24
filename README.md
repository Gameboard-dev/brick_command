# Brick Command

A mod for [Brickadia](https://brickadia.com) that adds a chat command that places a single brick. Made for Brickadia EA4 (CL18384).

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

## Development

| File                      | What it does                           |
| ------------------------- | -------------------------------------- |
| `shared/metadata.luau`    | Has the ID of each command.            |
| `shared/types.luau`       | Has every type the mod declares.       |
| `shared/permission.luau`  | Has the permissions commands need.     |
| `define/define.luau`      | Defines the command and its help text. |
| `server/server.luau`      | Starts the mod.                        |
| `server/command.luau`     | Lists what each command does.          |
| `server/parser.luau`      | Reads the arguments a player types.    |
| `server/pattern.luau`     | Has every string pattern.              |
| `server/player.luau`      | Handles Player methods.                |
| `server/brick.luau`       | Creates a new brick.                   |
| `server/placer.luau`      | Places the brick                       |
| `server/transaction.luau` | Wraps the Transaction system.          |
| `server/error.luau`       | Has error messages.                    |

After changing a file, run `br.Content.Reload` in the game's console.

### Adding a command

1. Add its ID to `shared/metadata.luau`.
2. Define it in `define/define.luau`, with an example in its help text.
3. Write its handler in `./server`, with its arguments and their defaults next to it, like `DEFAULT` in `server/placer.luau`. For an argument of a new type, add a reader to `READERS` in `server/parser.luau`.
4. Add its handler to `COMMANDS` in `server/command.luau`:

```luau
const COMMANDS: { [string]: TYPE.CommandHandler } = {
	[METADATA.COMMAND_ID] = PLACER.placeBrick,
	[METADATA.MY_COMMAND_ID] = MODULE.myFunction,
}
```

Set `rawArgs = true` in its definition. The function gets the player, or `nil` if the server console used the command, and the text typed after the command, which `PARSER.read` can read. If the command needs a player, start with `PLAYER.isValid`.

To stop the command and tell the player why, use `assert` with a message from `server/error.luau`.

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
