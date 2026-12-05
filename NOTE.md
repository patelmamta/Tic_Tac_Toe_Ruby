## Implementation

- Plain Ruby with a `lib/` + `bin/` layout
- `Board` owns the grid, validation, placement, and fullness checks
- `Game` is a pure model: state, history, turn order, and undo
- `GameRunner` is the application service that drives turns and win checks
- `WinChecker` is injected into `GameRunner` and bot strategies
- Strategy pattern for win rules and bot difficulty
- Factory pattern for creating strategies
- Stateless win rules, so they can be reused across games
- CLI is the composition root and owns terminal I/O; models never call `gets` or `puts`
- `Move` stores the previous cell state so the last move can be undone
- Minitest suite covering the board, strategies, game flow, and CLI
