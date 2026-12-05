# frozen_string_literal: true

module TicTacToe
  class Human < Player
    def initialize(name, symbol, console)
      super(name, symbol)
      @console = console
    end

    def choose_move(board)
      loop do
        row = @console.ask("Enter row (or 'undo'): ")
        return :undo if row && row.strip.casecmp("undo").zero?

        col = @console.ask("Enter column: ")
        row_number = Integer(row, exception: false)
        col_number = Integer(col, exception: false)

        return [row_number, col_number] if board.valid_move?(row_number, col_number)

        @console.say(
          "Invalid move. Enter a row and column from 0 to #{board.dimension - 1} for an empty cell."
        )
      end
    end
  end
end
