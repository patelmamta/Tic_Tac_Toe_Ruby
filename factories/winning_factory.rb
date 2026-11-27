class WinningFactory

  def self.get_factory(winning_strategy)
    strategy = nil
    if  winning_strategy == GameWinningStrategy::ROW
      strategy = RowWinningStrategy.new
    elsif winning_strategy == GameWinningStrategy::COLUMN
      strategy = ColumnWinningStrategy.new
    elsif winning_strategy == GameWinningStrategy::DIAGONAL
      strategy = DiagonalWinningStrategy.new
    elsif winning_strategy == GameWinningStrategy::ANTI_DIAGONAL
      strategy = AntiDiagonalWinningStrategy.new
    else
      strategy = CornerWinningStrategy.new
    end
    strategy
  end
end