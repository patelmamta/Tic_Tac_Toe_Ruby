# frozen_string_literal: true

module TicTacToe
  # One square on the board. A cell is either empty or holds a player's symbol.
  class Cell
    attr_reader :row, :col, :symbol

    def initialize(row, col, symbol = nil)
      @row = row
      @col = col
      @symbol = symbol
    end

    def empty?
      symbol.nil?
    end

    def filled?
      !empty?
    end

    def mark(symbol)
      raise ArgumentError, "cell at (#{row}, #{col}) is already filled" unless empty?

      @symbol = symbol
    end

    def clear
      @symbol = nil
    end

    def to_s
      empty? ? " " : symbol.to_s
    end
  end
end
