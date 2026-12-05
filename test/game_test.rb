# frozen_string_literal: true

require_relative "test_helper"

class GameTest < Minitest::Test
  include TestHelpers

  def setup
    @players = [
      ScriptedPlayer.new("Alice", symbol("X"), []),
      ScriptedPlayer.new("Bob", symbol("O"), [])
    ]
    @game = TicTacToe::Game.new(board: TicTacToe::Board.new(3), players: @players)
  end

  def test_starts_in_progress_with_the_first_player
    assert @game.in_progress?
    refute @game.over?
    assert_equal @players.first, @game.current_player
    assert_empty @game.moves
  end

  def test_advance_turn_rotates_players
    @game.advance_turn
    assert_equal @players.last, @game.current_player

    @game.advance_turn
    assert_equal @players.first, @game.current_player
  end

  def test_win_sets_winner_and_state
    @game.win!(@players.first)

    assert @game.over?
    assert_equal TicTacToe::GameState::WIN, @game.state
    assert_equal @players.first, @game.winner
  end

  def test_draw_sets_state
    @game.draw!

    assert @game.over?
    assert_equal TicTacToe::GameState::DRAW, @game.state
    assert_nil @game.winner
  end

  def test_commit_move_records_history
    move = place(@players.first, 0, 0)

    assert_equal move, @game.commit_move(move)
    assert_equal [move], @game.moves
  end

  def test_undo_restores_the_cell_and_the_turn
    @game.commit_move(place(@players.first, 0, 0))
    @game.advance_turn
    @game.commit_move(place(@players.last, 0, 1))

    move = @game.undo

    assert_equal @players.last, move.player
    assert @game.board.empty?(0, 1)
    assert_equal 1, @game.moves.size
    assert_equal @players.last, @game.current_player
    assert @game.in_progress?
  end

  def test_undo_after_a_win_resets_the_state
    @game.commit_move(place(@players.first, 0, 0))
    @game.win!(@players.first)

    @game.undo

    assert @game.in_progress?
    assert_nil @game.winner
    assert_equal @players.first, @game.current_player
    assert @game.board.empty?(0, 0)
  end

  def test_undo_with_no_moves_returns_nil
    assert_nil @game.undo
  end

  def test_rejects_too_few_players
    assert_raises(ArgumentError) do
      TicTacToe::Game.new(
        board: TicTacToe::Board.new(3),
        players: [@players.first]
      )
    end
  end

  def test_rejects_duplicate_symbols
    player_one = ScriptedPlayer.new("Alice", symbol("X"), [])
    player_two = ScriptedPlayer.new("Bob", symbol("X"), [])

    assert_raises(ArgumentError) do
      TicTacToe::Game.new(board: TicTacToe::Board.new(3), players: [player_one, player_two])
    end
  end

  private

  def place(player, row, col)
    cell = @game.board.cell_at(row, col)
    previous_symbol = cell.symbol
    @game.board.place(row, col, player.symbol)
    TicTacToe::Move.new(player, cell, previous_symbol)
  end
end
