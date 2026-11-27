class ColumnWinningStrategy < WinningStrategy
  attr_accessor(:col_count)

  def initialize
    @col_count = {}
  end

  def check_winner(row, col, dimension, symbol)
    unless col_count[col]
      col_count[col] = {}
    end

    unless col_count[col][symbol]
      col_count[col][symbol] = 0
    end

    col_count[col][symbol] = col_count[col][symbol] + 1

    if col_count[col][symbol] == dimension
      return true
    end

    false
  end

end