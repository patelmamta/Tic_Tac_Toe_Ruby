# frozen_string_literal: true

module TicTacToe
  class ColumnWinningStrategy < WinningStrategy
    def win?(board, symbol)
      board.dimension.times.any? do |col|
        board.dimension.times.all? do |row|
          same_symbol?(board.cell_at(row, col), symbol)
        end
      end
    end
  end
end
