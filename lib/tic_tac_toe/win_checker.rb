# frozen_string_literal: true

module TicTacToe
  # Domain collaborator that asks each winning rule whether a symbol has won.
  class WinChecker
    def initialize(strategies)
      @strategies = strategies
    end

    def winner?(board, symbol)
      @strategies.any? { |strategy| strategy.win?(board, symbol) }
    end
  end
end
