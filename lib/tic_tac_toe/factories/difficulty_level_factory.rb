# frozen_string_literal: true

module TicTacToe
  class DifficultyLevelFactory
    def self.for(level, win_checker:)
      case level
      when DifficultyLevel::EASY
        EasyLevelStrategy.new
      when DifficultyLevel::MEDIUM
        MediumLevelStrategy.new(win_checker)
      when DifficultyLevel::HARD
        HardLevelStrategy.new(win_checker)
      else
        raise ArgumentError, "Unknown difficulty level: #{level.inspect}"
      end
    end
  end
end
