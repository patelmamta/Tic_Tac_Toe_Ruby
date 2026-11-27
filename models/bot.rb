# frozen_string_literal: true
# Inbuilt bot , that play with user
class Bot < Player
  attr_accessor(:defficulty_level, :difficulty_level_strategy)


  def initialize(name, char_symbol, difficulty_level)
    super(name, char_symbol)
    # @difficulty_level = difficulty_level
    @difficulty_level_strategy = DifficultyLevelFactory.get_factory(difficulty_level)
  end

  def make_move(board)
    BotMoveService.new(self, board).move
  end



end