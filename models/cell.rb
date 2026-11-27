# frozen_string_literal: true
# Board has n dimension cells which is filled by user
class Cell
  attr_accessor(:row, :col, :cell_state, :char_symbol)


  def initialize(row, col, cell_state, char_symbol)
    @row = row
    @col = col
    @cell_state = cell_state
    @char_symbol = char_symbol
  end
end