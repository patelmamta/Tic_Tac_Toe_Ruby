# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path("../lib", __dir__)

require "tic_tac_toe"
require "minitest/autorun"

module TestHelpers
  class FakeConsole
    attr_reader :messages

    def initialize(inputs = [])
      @inputs = inputs.dup
      @messages = []
    end

    def ask(prompt)
      @messages << prompt
      raise EOFError, "input closed" if @inputs.empty?

      @inputs.shift
    end

    def say(message)
      @messages << message
    end

    def output
      @messages.join("\n")
    end
  end

  class ScriptedPlayer < TicTacToe::Player
    attr_reader :positions

    def initialize(name, symbol, positions)
      super(name, symbol)
      @positions = positions.dup
    end

    def choose_move(_board)
      positions.shift
    end
  end

  def symbol(char)
    TicTacToe::CharSymbol.new(char)
  end

  def win_checker
    TicTacToe::WinChecker.new(TicTacToe::WinningFactory.default_strategies)
  end

  def board_with(dimension, marks)
    board = TicTacToe::Board.new(dimension)
    marks.each do |(row, col, char)|
      board.place(row, col, symbol(char))
    end
    board
  end
end
