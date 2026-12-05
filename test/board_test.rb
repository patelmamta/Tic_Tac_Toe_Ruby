# frozen_string_literal: true

require_relative "test_helper"

class BoardTest < Minitest::Test
  include TestHelpers

  def setup
    @board = TicTacToe::Board.new(3)
  end

  def test_new_board_is_empty
    assert @board.empty?(0, 0)
    refute @board.full?
    assert_equal 9, @board.empty_cells.size
  end

  def test_rejects_invalid_dimensions
    assert_raises(ArgumentError) { TicTacToe::Board.new(2) }
    assert_raises(ArgumentError) { TicTacToe::Board.new("3") }
  end

  def test_valid_position_rejects_out_of_range_values
    refute @board.valid_position?(-1, 0)
    refute @board.valid_position?(0, 3)
    refute @board.valid_position?(3, 0)
    refute @board.valid_position?(nil, 0)
    refute @board.valid_position?("0", 0)
  end

  def test_place_and_clear
    assert @board.place(0, 0, symbol("X"))
    assert @board.cell_at(0, 0).filled?
    assert_equal "X", @board.cell_at(0, 0).to_s

    assert @board.clear(0, 0)
    assert @board.empty?(0, 0)
  end

  def test_place_rejects_filled_cell
    assert @board.place(0, 0, symbol("X"))
    refute @board.place(0, 0, symbol("O"))
    assert_equal "X", @board.cell_at(0, 0).to_s
  end

  def test_full_board
    @board.each_cell { |cell| @board.place(cell.row, cell.col, symbol("X")) }

    assert @board.full?
    assert_empty @board.empty_cells
  end

  def test_cell_at_out_of_range_returns_nil
    assert_nil @board.cell_at(-1, 0)
    assert_nil @board.cell_at(0, 9)
  end
end
