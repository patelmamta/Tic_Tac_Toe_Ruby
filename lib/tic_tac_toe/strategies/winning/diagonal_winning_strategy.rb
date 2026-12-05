# frozen_string_literal: true

module TicTacToe
  class DiagonalWinningStrategy < WinningStrategy
    def win?(board, symbol)
      board.dimension.times.all? do |index|
        same_symbol?(board.cell_at(index, index), symbol)
      end
    end
  end
end
