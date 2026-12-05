# frozen_string_literal: true

module TicTacToe
  # Sets up players and runs the game loop. All user-facing text lives here.
  class CLI
    BOT_SYMBOLS = (%w[X O] + ("A".."Z").to_a).freeze

    def initialize(console: Console.new)
      @console = console
    end

    def run
      @console.say("Welcome to Tic Tac Toe!")
      win_checker = WinChecker.new(WinningFactory.default_strategies)
      dimension = read_integer("Enter size of the game board (3-10): ", 3, 10)
      players = build_players(dimension, win_checker)
      game = Game.new(board: Board.new(dimension), players: players)
      GameRunner.new(game: game, win_checker: win_checker, console: @console).play
    rescue EOFError
      @console.say("Input closed. Goodbye.")
    end

    private

    def build_players(dimension, win_checker)
      max_players = dimension - 1
      count = read_integer("Enter number of players (2-#{max_players}): ", 2, max_players)
      players = []

      count.times do |index|
        type = read_choice("Player #{index + 1} - (h)uman or (b)ot? ", %w[h b])
        players << if type == "h"
                     build_human(players)
                   else
                     build_bot(index, players, win_checker)
                   end
      end

      players
    end

    def build_human(players)
      name = read_name("Enter player name: ")
      symbol = read_symbol("Enter symbol for #{name}: ", players)
      Human.new(name, symbol, @console)
    end

    def build_bot(index, players, win_checker)
      difficulty = read_choice("Bot difficulty - (e)asy, (m)edium, (h)ard? ", %w[e m h])
      level = { "e" => DifficultyLevel::EASY, "m" => DifficultyLevel::MEDIUM, "h" => DifficultyLevel::HARD }[difficulty]
      strategy = DifficultyLevelFactory.for(level, win_checker: win_checker)
      Bot.new("Bot #{index + 1}", next_symbol(players), strategy)
    end

    def read_integer(prompt, min, max)
      loop do
        value = @console.ask(prompt)
        number = Integer(value, exception: false)
        return number if number&.between?(min, max)

        @console.say("Please enter a number between #{min} and #{max}.")
      end
    end

    def read_choice(prompt, choices)
      loop do
        value = @console.ask(prompt)&.strip&.downcase
        return value if choices.include?(value)

        @console.say("Please choose one of: #{choices.join(', ')}.")
      end
    end

    def read_name(prompt)
      loop do
        name = @console.ask(prompt)&.strip
        return name unless name.nil? || name.empty?

        @console.say("Name cannot be empty.")
      end
    end

    def read_symbol(prompt, players)
      loop do
        value = @console.ask(prompt)&.strip&.upcase

        if value.nil? || !value.match?(/\A[A-Za-z0-9]\z/)
          @console.say("Symbol must be a single letter or digit.")
        elsif players.any? { |player| player.symbol == value }
          @console.say("Symbol '#{value}' is already taken.")
        else
          return CharSymbol.new(value)
        end
      end
    end

    def next_symbol(players)
      used = players.map { |player| player.symbol.to_s }
      BOT_SYMBOLS.find { |candidate| !used.include?(candidate) } || raise("No symbols left for a bot")
    end
  end
end
