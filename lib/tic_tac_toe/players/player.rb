# frozen_string_literal: true

module TicTacToe
  class Player
    attr_reader :name, :symbol

    def initialize(name, symbol)
      @name = name
      @symbol = symbol
    end

    def choose_move(_board)
      raise NotImplementedError, "#{self.class} must implement #choose_move"
    end
  end
end
