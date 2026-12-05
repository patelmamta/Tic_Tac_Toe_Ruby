# frozen_string_literal: true

module TicTacToe
  class AntiDiagonalWinningStrategy < WinningStrategy
    def win?(board, symbol)
      board.dimension.times.all? do |index|
        same_symbol?(board.cell_at(index, board.dimension - 1 - index), symbol)
      end
    end
  end
end
