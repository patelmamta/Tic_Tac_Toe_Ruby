# frozen_string_literal: true
# Game board for a game
class Board
  attr_accessor(:cells, :dimension)

  def initialize(dimension, cells)
    @cells = cells
    @dimension = dimension
  end
end
