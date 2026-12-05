# frozen_string_literal: true

module TicTacToe
  # Base class for all winning rules. Rules are stateless: they inspect the board.
  class WinningStrategy
    def win?(_board, _symbol)
      raise NotImplementedError, "#{self.class} must implement #win?"
    end

    private

    def same_symbol?(cell, symbol)
      !cell.empty? && cell.symbol == symbol
    end
  end
end
