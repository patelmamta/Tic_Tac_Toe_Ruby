# frozen_string_literal: true

# Represents a move made by a player on a Tic-Tac-Toe board.
class Move
  attr_accessor(:player, :cell)

  def initialize(player, cell)
    @player = player
    @cell = cell
  end
end