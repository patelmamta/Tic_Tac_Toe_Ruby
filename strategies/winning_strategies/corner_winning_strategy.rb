class CornerWinningStrategy < WinningStrategy
  attr_accessor(:corner_count)

  def initialize
    @corner_count = {}
  end

  def check_winner(row, col, dimension, symbol)
    unless (row == col && (row == 0 || row == dimension - 1)) || (row == 0 && col == dimension - 1) || (row == dimension - 1 && col == 0)
      return false
    end

    unless corner_count[symbol]
      corner_count[symbol] = 0
    end
    corner_count[symbol] = corner_count[symbol] + 1
    if corner_count[symbol] == 4
      return true
    end
    false
  end
end