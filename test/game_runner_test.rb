# frozen_string_literal: true

require_relative "test_helper"

class GameRunnerTest < Minitest::Test
  include TestHelpers

  def test_play_turn_places_move_and_advances
    players = [
      ScriptedPlayer.new("Alice", symbol("X"), [[0, 0]]),
      ScriptedPlayer.new("Bob", symbol("O"), [])
    ]
    game = build_game(players)

    build_runner(game).play_turn

    assert_equal "X", game.board.cell_at(0, 0).to_s
    assert_equal 1, game.moves.size
    assert_equal players.last, game.current_player
  end

  def test_detects_a_win
    players = [
      ScriptedPlayer.new("Alice", symbol("X"), [[0, 0], [1, 0], [2, 0]]),
      ScriptedPlayer.new("Bob", symbol("O"), [[0, 1], [0, 2]])
    ]
    game = build_game(players)
    runner = build_runner(game)

    5.times { runner.play_turn }

    assert game.over?
    assert_equal TicTacToe::GameState::WIN, game.state
    assert_equal players.first, game.winner
    assert_equal 5, game.moves.size
  end

  def test_detects_a_draw
    players = [
      ScriptedPlayer.new("Alice", symbol("X"),
                         [[0, 0], [0, 2], [1, 0], [2, 1], [2, 2]]),
      ScriptedPlayer.new("Bob", symbol("O"),
                         [[0, 1], [1, 1], [1, 2], [2, 0]])
    ]
    game = build_game(players)
    runner = build_runner(game)

    9.times { runner.play_turn }

    assert game.over?
    assert_equal TicTacToe::GameState::DRAW, game.state
    assert_nil game.winner
  end

  def test_invalid_move_does_not_advance_the_turn
    players = [
      ScriptedPlayer.new("Alice", symbol("X"), [[0, 0]]),
      ScriptedPlayer.new("Bob", symbol("O"), [[0, 0], [0, 1]])
    ]
    game = build_game(players)
    runner = build_runner(game)

    runner.play_turn
    assert_nil runner.play_turn

    assert_equal players.last, game.current_player
    assert_equal 1, game.moves.size

    runner.play_turn
    assert_equal "O", game.board.cell_at(0, 1).to_s
    assert_equal players.first, game.current_player
  end

  def test_undo_restores_the_cell_and_the_turn
    players = [
      ScriptedPlayer.new("Alice", symbol("X"), [[0, 0]]),
      ScriptedPlayer.new("Bob", symbol("O"), [[0, 1], [1, 1]])
    ]
    game = build_game(players)
    runner = build_runner(game)

    runner.play_turn
    runner.play_turn
    assert game.board.cell_at(0, 1).filled?

    assert runner.undo
    assert game.in_progress?
    assert game.board.empty?(0, 1)
    assert_equal 1, game.moves.size
    assert_equal players.last, game.current_player

    runner.play_turn
    assert_equal "O", game.board.cell_at(1, 1).to_s
  end

  def test_undo_with_no_moves_reports_and_returns_false
    players = [
      ScriptedPlayer.new("Alice", symbol("X"), []),
      ScriptedPlayer.new("Bob", symbol("O"), [])
    ]
    game = build_game(players)
    console = FakeConsole.new
    runner = build_runner(game, console: console)

    refute runner.undo
    assert_includes console.output, "There is no move to undo."
  end

  def test_play_announces_the_winner
    players = [
      ScriptedPlayer.new("Alice", symbol("X"), [[0, 0], [1, 0], [2, 0]]),
      ScriptedPlayer.new("Bob", symbol("O"), [[0, 1], [0, 2]])
    ]
    game = build_game(players)
    console = FakeConsole.new

    build_runner(game, console: console).play

    assert_includes console.output, "Alice won the game!"
  end

  private

  def build_game(players)
    TicTacToe::Game.new(board: TicTacToe::Board.new(3), players: players)
  end

  def build_runner(game, console: FakeConsole.new)
    TicTacToe::GameRunner.new(game: game, win_checker: win_checker, console: console)
  end
end
