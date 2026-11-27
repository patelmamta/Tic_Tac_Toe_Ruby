# frozen_string_literal: true
# Main tic_tac_toe game with details. Gets board size, player list, winning_strategy_list etc
class Game
  attr_accessor(:board, :players, :winning_strategy_list, :next_player_index, :winner, :game_state, :moves)


  def initialize(dimension, players, winning_strategy_list)
    cells = generate_cells(dimension)
    @board = Board.new(dimension, cells)
    @winning_strategy_list = get_winning_strategy_list(winning_strategy_list)
    @players = players
    @next_player_index = 0
    @game_state = GameState::IN_PROGRESS
    @winner = nil
    @moves = []
  end

  def make_move
    GameMoveService.new(self).play_game
  end

  def display_game
    DisplayGameService.display_game(self)
  end

  private

  def generate_cells(dimension)
    cells = []
    (0...dimension).each do |i|
      mat = []
      (0...dimension).each do |j|
        mat << Cell.new(i, j, CellState::EMPTY, nil)
      end
      cells << mat
    end
    cells
  end

  def get_winning_strategy_list(winning_strategy_list)
    winning_strategies = []
    winning_strategy_list.each do |winning_strategy|
      winning_strategy_obj = WinningFactory.get_factory(winning_strategy)
      winning_strategies << winning_strategy_obj
    end
    winning_strategies
  end

end