# frozen_string_literal: true

module TicTacToe
  # Optional, non-standard rule: owning all four corners wins.
  class CornerWinningStrategy < WinningStrategy
    def win?(board, symbol)
      last = board.dimension - 1
      corners = [[0, 0], [0, last], [last, 0], [last, last]]
      corners.all? { |row, col| same_symbol?(board.cell_at(row, col), symbol) }
    end
  end
end
