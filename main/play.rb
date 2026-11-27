require_relative "../config/loader"

class Play
  puts 'Enter size of the game board. Size of the board at least 3 and max 10'
  dimension = gets.chomp.to_i
  players = []
  puts "The game should require at least 2 and max #{dimension - 1} players"

  puts "Enter first player with symbol:"
  puts 'Enter symbol'
  char = gets.chomp
  puts 'Enter player name:'
  name = gets.chomp
  puts "Enter Your email:"
  email = gets.chomp
  puts "Enter password:"
  password = gets.chomp
  symbol = CharSymbol.new(char)
  player = Human.new(name, symbol, email, password)
  players << player

  bot_symbol = CharSymbol.new("O")
  difficulty_level = BotDifficultyLevel::EASY
  player1 = Bot.new('Bot', bot_symbol, difficulty_level)
  players << player1

  winning_strategy_list = [GameWinningStrategy::ROW, GameWinningStrategy::COLUMN, GameWinningStrategy::DIAGONAL, GameWinningStrategy::ANTI_DIAGONAL, GameWinningStrategy::CORNER]

  game = Game.new(dimension, players, winning_strategy_list)

  while game.game_state == GameState::IN_PROGRESS
    game.make_move()
    game.display_game

  end

  if game.game_state == GameState::WIN
      puts "#{game.winner.name} won the game"
  end

  if game.game_state == GameState::DRAW
    puts 'The game has been drawn'
  end
end