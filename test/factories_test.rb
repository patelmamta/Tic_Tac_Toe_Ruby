# frozen_string_literal: true

require_relative "test_helper"

class FactoriesTest < Minitest::Test
  include TestHelpers

  def test_difficulty_factory_maps_every_level
    assert_instance_of TicTacToe::EasyLevelStrategy,
                       TicTacToe::DifficultyLevelFactory.for(
                         TicTacToe::DifficultyLevel::EASY, win_checker: win_checker
                       )
    assert_instance_of TicTacToe::MediumLevelStrategy,
                       TicTacToe::DifficultyLevelFactory.for(
                         TicTacToe::DifficultyLevel::MEDIUM, win_checker: win_checker
                       )
    assert_instance_of TicTacToe::HardLevelStrategy,
                       TicTacToe::DifficultyLevelFactory.for(
                         TicTacToe::DifficultyLevel::HARD, win_checker: win_checker
                       )
  end

  def test_difficulty_factory_rejects_unknown_levels
    assert_raises(ArgumentError) do
      TicTacToe::DifficultyLevelFactory.for(99, win_checker: win_checker)
    end
  end

  def test_winning_factory_maps_every_rule
    assert_instance_of TicTacToe::RowWinningStrategy,
                       TicTacToe::WinningFactory.for(TicTacToe::WinningRule::ROW)
    assert_instance_of TicTacToe::ColumnWinningStrategy,
                       TicTacToe::WinningFactory.for(TicTacToe::WinningRule::COLUMN)
    assert_instance_of TicTacToe::DiagonalWinningStrategy,
                       TicTacToe::WinningFactory.for(TicTacToe::WinningRule::DIAGONAL)
    assert_instance_of TicTacToe::AntiDiagonalWinningStrategy,
                       TicTacToe::WinningFactory.for(TicTacToe::WinningRule::ANTI_DIAGONAL)
    assert_instance_of TicTacToe::CornerWinningStrategy,
                       TicTacToe::WinningFactory.for(TicTacToe::WinningRule::CORNER)
  end

  def test_default_rules_exclude_corner
    strategies = TicTacToe::WinningFactory.default_strategies

    assert_equal 4, strategies.size
    refute strategies.any?(TicTacToe::CornerWinningStrategy)
  end

  def test_winning_factory_rejects_unknown_rules
    assert_raises(ArgumentError) { TicTacToe::WinningFactory.for(99) }
  end
end
