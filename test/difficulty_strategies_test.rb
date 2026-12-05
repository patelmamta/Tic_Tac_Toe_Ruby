# frozen_string_literal: true

require_relative "test_helper"

class DifficultyStrategiesTest < Minitest::Test
  include TestHelpers

  def test_easy_picks_the_first_empty_cell
    board = board_with(3, [[0, 0, "X"]])
    strategy = TicTacToe::EasyLevelStrategy.new

    assert_equal [0, 1], strategy.choose_move(board, symbol("O"))
  end

  def test_medium_takes_an_immediate_win
    board = board_with(3, [[0, 0, "X"], [0, 1, "X"]])
    strategy = TicTacToe::MediumLevelStrategy.new(win_checker)

    assert_equal [0, 2], strategy.choose_move(board, symbol("X"))
  end

  def test_medium_blocks_an_opponent_win
    board = board_with(3, [[0, 0, "O"], [0, 1, "O"]])
    strategy = TicTacToe::MediumLevelStrategy.new(win_checker)

    assert_equal [0, 2], strategy.choose_move(board, symbol("X"))
  end

  def test_medium_prefers_the_center
    board = TicTacToe::Board.new(3)
    strategy = TicTacToe::MediumLevelStrategy.new(win_checker)

    assert_equal [1, 1], strategy.choose_move(board, symbol("X"))
  end

  def test_hard_takes_an_immediate_win
    board = board_with(3, [[0, 0, "X"], [0, 1, "X"]])
    strategy = TicTacToe::HardLevelStrategy.new(win_checker)

    assert_equal [0, 2], strategy.choose_move(board, symbol("X"))
  end

  def test_hard_blocks_an_opponent_win
    board = board_with(3, [[0, 0, "O"], [0, 1, "O"]])
    strategy = TicTacToe::HardLevelStrategy.new(win_checker)

    assert_equal [0, 2], strategy.choose_move(board, symbol("X"))
  end

  def test_hard_falls_back_to_medium_on_larger_boards
    board = TicTacToe::Board.new(4)
    strategy = TicTacToe::HardLevelStrategy.new(win_checker)

    assert_equal [2, 2], strategy.choose_move(board, symbol("X"))
  end
end
