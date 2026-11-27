class RowWinningStrategy < WinningStrategy
  attr_accessor(:row_count)

  def initialize
    @row_count = {}
  end

  def check_winner(row, col, dimension, symbol)
    unless row_count[row]
      row_count[row] = {}
    end
    unless row_count[row][symbol]
      row_count[row][symbol] = 0
    end
    row_count[row][symbol] = row_count[row][symbol] + 1
    if row_count[row][symbol] == dimension
      return true
    end

    false
  end
end