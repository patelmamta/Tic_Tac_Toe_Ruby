class GameMoveService
  attr_accessor :game

  def initialize(game)
    @game = game
  end

  def play_game
    player = game.players[game.next_player_index]
    puts "Now #{player.name} turns: "

    move = player.make_move(game.board)
    game.moves << move

    game.winning_strategy_list.each do |obj|
      if obj.check_winner(move.cell.row, move.cell.col, game.board.dimension, player.char_symbol)
        game.winner = player
        game.game_state = GameState::WIN
        break
      end
    end

    if game.game_state == GameState::IN_PROGRESS
      if game.moves.length == (game.board.dimension * game.board.dimension)
        game.game_state = GameState::DRAW
      end
    end
    game.next_player_index = (game.next_player_index + 1) % game.players.length
  end
end