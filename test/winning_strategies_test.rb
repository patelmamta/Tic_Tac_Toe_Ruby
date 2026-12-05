# frozen_string_literal: true

require_relative "test_helper"

class WinningStrategiesTest < Minitest::Test
  include TestHelpers

  def test_row_win
    board = board_with(3, [[0, 0, "X"], [0, 1, "X"], [0, 2, "X"]])
    assert TicTacToe::RowWinningStrategy.new.win?(board, symbol("X"))
    refute TicTacToe::RowWinningStrategy.new.win?(board, symbol("O"))
  end

  def test_column_win
    board = board_with(3, [[0, 1, "X"], [1, 1, "X"], [2, 1, "X"]])
    assert TicTacToe::ColumnWinningStrategy.new.win?(board, symbol("X"))
  end

  def test_diagonal_win
    board = board_with(3, [[0, 0, "X"], [1, 1, "X"], [2, 2, "X"]])
    assert TicTacToe::DiagonalWinningStrategy.new.win?(board, symbol("X"))
  end

  def test_anti_diagonal_win_on_three_by_three
    board = board_with(3, [[0, 2, "X"], [1, 1, "X"], [2, 0, "X"]])
    assert TicTacToe::AntiDiagonalWinningStrategy.new.win?(board, symbol("X"))
  end

  def test_anti_diagonal_win_on_four_by_four
    board = board_with(4, [[0, 3, "X"], [1, 2, "X"], [2, 1, "X"], [3, 0, "X"]])
    assert TicTacToe::AntiDiagonalWinningStrategy.new.win?(board, symbol("X"))
  end

  def test_anti_diagonal_win_on_five_by_five
    board = board_with(5, [[0, 4, "X"], [1, 3, "X"], [2, 2, "X"], [3, 1, "X"], [4, 0, "X"]])
    assert TicTacToe::AntiDiagonalWinningStrategy.new.win?(board, symbol("X"))
  end

  def test_partial_line_is_not_a_win
    board = board_with(3, [[0, 0, "X"], [0, 1, "X"]])
    refute TicTacToe::RowWinningStrategy.new.win?(board, symbol("X"))
    refute TicTacToe::ColumnWinningStrategy.new.win?(board, symbol("X"))
    refute TicTacToe::DiagonalWinningStrategy.new.win?(board, symbol("X"))
  end

  def test_corner_rule_is_opt_in_and_works
    board = board_with(3, [[0, 0, "X"], [0, 2, "X"], [2, 0, "X"], [2, 2, "X"]])
    assert TicTacToe::CornerWinningStrategy.new.win?(board, symbol("X"))
  end
end
