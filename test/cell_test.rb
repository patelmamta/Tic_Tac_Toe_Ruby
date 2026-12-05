# frozen_string_literal: true

require_relative "test_helper"

class CellTest < Minitest::Test
  include TestHelpers

  def test_new_cell_is_empty
    cell = TicTacToe::Cell.new(0, 0)
    assert cell.empty?
    refute cell.filled?
    assert_equal " ", cell.to_s
  end

  def test_mark_and_clear
    cell = TicTacToe::Cell.new(0, 0)
    cell.mark(symbol("X"))

    assert cell.filled?
    assert_equal "X", cell.to_s

    cell.clear
    assert cell.empty?
  end

  def test_marking_a_filled_cell_raises
    cell = TicTacToe::Cell.new(0, 0)
    cell.mark(symbol("X"))

    assert_raises(ArgumentError) { cell.mark(symbol("O")) }
  end
end
