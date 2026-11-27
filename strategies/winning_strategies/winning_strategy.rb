class WinningStrategy

  def check_winner(row, col, dimension, symbol)
    raise NotImplementedError "#{self.class} must implement check_winner method"

  end
end