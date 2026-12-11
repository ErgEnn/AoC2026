# AoC 2026 in Elixir

I am learning Elixir as a new language by solving Advent of Code 2026 day by day.
Each day lives in `aoc2026_NN/`: the solution module in `day_NN.ex` (compiled by the root `mix.exs` so ElixirLS shows errors), the tests and runner in `day_NN.exs`, and the real input in `input.txt` next to them. Days 1 and 2 are single `.exs` scripts.
Shared helpers live in `lib/util.ex` (module `Util`, e.g. `Util.lines/1`). From day 9 on, every new day's modules `import Util` and every runner starts with `Code.require_file("../lib/util.ex", __DIR__)`.

## How to help

- Do not write solutions and do not edit my code unless I explicitly ask.
- When I describe a task, give me the building blocks I need (functions, syntax, concepts) as concisely as possible, not the assembled solution.
- I use VS Code with the Vim plugin, so I sometimes ask how to do a movement or edit in Vim. Answer for that setup.

## Cheatsheets

Two files in the repo root, kept up to date by you without me asking:

- `cheatsheet_elixir.txt`: Elixir building blocks and concepts
- `cheatsheet_vim.txt`: Vim and VS Code keybinds

Update them:

- every time I ask about an Elixir concept or function, or a Vim/VS Code command
- every day, with the new building blocks that day's puzzle needed

Keep entries short (one line where possible, a tiny example at most), grouped by topic, and don't duplicate what is already there.
