# frozen_string_literal: true

module TicTacToe
  class Bot < Player
    attr_reader :difficulty_strategy

    def initialize(name, symbol, difficulty_strategy)
      super(name, symbol)
      @difficulty_strategy = difficulty_strategy
    end

    def choose_move(board)
      difficulty_strategy.choose_move(board, symbol)
    end
  end
end
