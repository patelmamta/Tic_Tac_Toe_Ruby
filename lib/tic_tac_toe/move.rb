# frozen_string_literal: true

module TicTacToe
  # A completed move, including enough information to undo it.
  class Move
    attr_reader :player, :cell, :previous_symbol

    def initialize(player, cell, previous_symbol = nil)
      @player = player
      @cell = cell
      @previous_symbol = previous_symbol
    end

    def undo
      cell.clear
      cell.mark(previous_symbol) if previous_symbol
    end
  end
end
