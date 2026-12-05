# frozen_string_literal: true

module TicTacToe
  class RowWinningStrategy < WinningStrategy
    def win?(board, symbol)
      board.rows.any? do |row|
        row.all? { |cell| same_symbol?(cell, symbol) }
      end
    end
  end
end
