# Tic Tac Toe (Ruby)

A terminal Tic Tac Toe game built with plain Ruby and no framework.

## Features

- Human vs bot or multiple human/bot players
- Configurable board size (3–10)
- Easy, medium, and hard bots (hard uses minimax on 3×3)
- Input validation for board size, player count, symbols, and moves
- Undo the last move by typing `undo` when asked for a row
- Row, column, diagonal, and anti-diagonal win detection for every board size

## Requirements

- Ruby 3.1+

## Run

```bash
ruby bin/tic_tac_toe
```

Or with Bundler:

```bash
bundle install
bundle exec ruby bin/tic_tac_toe
```

## Test

```bash
rake test
```

## Structure

```
bin/tic_tac_toe          # executable entry point
lib/tic_tac_toe.rb       # requires the library
lib/tic_tac_toe/
  board.rb               # grid, placement, validation, fullness
  cell.rb
  game.rb                # pure state: players, history, turn order, undo
  move.rb
  win_checker.rb         # domain collaborator over winning rules
  players/               # player, human, bot
  enums/                 # game state, difficulty, winning rules
  factories/             # difficulty and winning-rule factories
  services/
    game_runner.rb       # turn loop, win/draw checks, announcements
  strategies/
    difficulty/          # easy, medium, hard
    winning/             # row, column, diagonal, anti-diagonal, corner
  cli/                   # console wrapper
  cli.rb                 # setup prompts and composition root
test/                    # Minitest suite
```

## Example

```
| X | O | O |
|---|---|---|
| X |   |   |
|---|---|---|
| X |   |   |

Alice won the game!
```
