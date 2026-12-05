# frozen_string_literal: true

require_relative "test_helper"

class CLITest < Minitest::Test
  include TestHelpers

  def test_human_can_win_a_game_against_an_easy_bot
    console = FakeConsole.new(%w[3 2 h Alice X b e 0 0 1 0 2 0])

    TicTacToe::CLI.new(console: console).run

    assert_includes console.output, "Alice won the game!"
  end

  def test_invalid_board_size_is_retried
    console = FakeConsole.new(%w[2 11 3 2 h Alice X b e 0 0 1 0 2 0])

    TicTacToe::CLI.new(console: console).run

    assert_includes console.output, "Please enter a number between 3 and 10."
    assert_includes console.output, "Alice won the game!"
  end

  def test_duplicate_symbol_is_rejected
    console = FakeConsole.new(%w[3 2 h Alice X h Bob X O])

    TicTacToe::CLI.new(console: console).run

    assert_includes console.output, "Symbol 'X' is already taken."
  end
end
