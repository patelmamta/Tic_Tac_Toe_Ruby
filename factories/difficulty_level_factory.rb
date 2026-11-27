class DifficultyLevelFactory

  def self.get_factory(difficult_level)
    if  difficult_level == BotDifficultyLevel::EASY
      return EasyLevelStrategy.new
    elsif difficulty_level = BotDifficultyLevel::MEDIUM
      return MediumLevelStrategy.new
    else
      return HardLevelStrategy.new
    end
  end
end