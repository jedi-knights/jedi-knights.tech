---
title: "yaml.nvim — a YAML parsing API for Lua inside Neovim"
description: "A Neovim plugin that exposes a full YAML parsing API for Lua — read, write, and manipulate YAML safely from inside plugins. Pure Lua, no external dependencies."
date: 2026-12-25
tags: ["neovim", "plugin", "yaml", "library"]
---

## What it is

**yaml.nvim** gives Lua code running inside Neovim a full YAML parsing API. Parse a YAML string to a Lua table, encode a Lua table back to YAML, read from and write to YAML files, modify YAML files safely with helper functions. Pure Lua, no external dependencies.

## Who it's for

Other Neovim plugins. yaml.nvim is a **library** — it exposes an API for Lua code, not user-facing commands. If you're building a plugin that reads a project's YAML config, writes out a YAML state file, or modifies YAML in a buffer, yaml.nvim is the layer underneath.

## What it does

- **Parse** — convert a YAML string or file to a Lua table.
- **Encode** — convert a Lua table back to a YAML string.
- **File I/O** — read from and write to YAML files with error handling.
- **Manipulate** — helper functions for safely modifying existing YAML files (preserve comments where the format permits, update specific keys without rewriting the whole file).
- **Safe** — every operation returns `(value, err)` so the caller never has to catch an exception.

## The smallest complete example

```lua
local yaml = require('yaml')

local yaml_string = [[
name: John Doe
age: 30
hobbies:
  - reading
  - coding
]]

local data, err = yaml.parse(yaml_string)
if data then
  print(data.name)         -- "John Doe"
  print(data.age)          -- 30
  print(data.hobbies[1])   -- "reading"
else
  print("Error:", err)
end
```

## Status

Active. Pure Lua implementation, no external dependencies.

## What you'll need

- **Neovim** (any recent version — pure Lua, no Neovim-API dependencies that would pin a minimum).

## Where to get it

[github.com/jedi-knights/yaml.nvim](https://github.com/jedi-knights/yaml.nvim)
