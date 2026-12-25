-- Luau has its own simpler version of regular expressions.
-- This file lists some of them. Their expressions should not be confused
-- with standard RegEx which uses \d instead of %d for example.
-- https://create.roblox.com/docs/luau/strings#string-pattern-reference
--
-- Usage:
-- `text:match(pattern)` returns the first match, equivalent to `re.search` in Python.
-- `text:gmatch(pattern)` loops over every match, equivalent to `re.finditer` in Python.
-- `text:gsub(pattern, new)` replaces every match with `new`, equivalent to `re.sub` in Python.

--- Builds a lua pattern that matches any one of `parts`.
local function anyOf(...: string): string
	return `[{table.concat({ ... })}]`
end

--- Builds a lua pattern that matches a single `part`.
local function capture(part: string): string
	return `({part})`
end

const START = "^"; const DIGIT = "%d"; const LETTER = "%a"; const SPACE = "%s"; const ANY_CHARACTER = "."
const ANY_AND_ALL = "*"; const ONE_OR_MORE = "+"; const FEWEST = "-"
const LETTERS = `{LETTER}{ONE_OR_MORE}`; const DIGITS = `{DIGIT}{ONE_OR_MORE}`
const CHARACTERS = `{ANY_CHARACTER}{FEWEST}`; const SPACES = `{SPACE}{ANY_AND_ALL}`
const OPEN_BRACKET = "%("; const CLOSE_BRACKET = "%)"
const ARGUMENT = `{capture(LETTERS)}{SPACES}={SPACES}`

const PATTERN = table.freeze({
	--- Matches `name="value"`. Captures the name and the value.
	QUOTED_ARGUMENT = `{ARGUMENT}"{capture(CHARACTERS)}"`,
	--- Matches `name=(value)`. Captures the name and the value.
	BRACKETED_ARGUMENT = `{ARGUMENT}{OPEN_BRACKET}{capture(CHARACTERS)}{CLOSE_BRACKET}`,
	--- Matches what can be between two arguments.
	SPACED_COMMA_SEPARATOR = anyOf(SPACE, ","),
	--- Matches a `/` at the start of the text.
	LEADING_SLASH = `{START}/`,
	--- Matches what `assert` puts before an error message e.g., "brick_command/shared/parser.luau:22: ".
	CODE_LOCATION = `{START}{CHARACTERS}:{DIGITS}: `,
})

return PATTERN
