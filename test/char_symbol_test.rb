# frozen_string_literal: true

require_relative "test_helper"

class CharSymbolTest < Minitest::Test
  include TestHelpers

  def test_rejects_multi_character_symbols
    assert_raises(ArgumentError) { TicTacToe::CharSymbol.new("XY") }
  end

  def test_equality_uses_the_character
    assert_equal symbol("X"), symbol("X")
    assert_equal symbol("X"), "X"
    refute_equal symbol("X"), symbol("O")
  end

  def test_usable_as_a_hash_key
    counts = Hash.new(0)
    counts[symbol("X")] += 1
    counts[symbol("X")] += 1

    assert_equal 2, counts[symbol("X")]
  end
end
