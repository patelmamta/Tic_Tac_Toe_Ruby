# frozen_string_literal: true

module TicTacToe
  # Pure game state. It does not read input, write output, or call services.
  class Game
    attr_reader :board, :players, :winner, :state, :moves

    def initialize(board:, players:)
      @board = board
      @players = players
      validate_players!
      @state = GameState::IN_PROGRESS
      @winner = nil
      @moves = []
      @next_player_index = 0
    end

    def in_progress?
      state == GameState::IN_PROGRESS
    end

    def over?
      !in_progress?
    end

    def current_player
      players[@next_player_index]
    end

    def commit_move(move)
      moves << move
      move
    end

    def win!(player)
      @winner = player
      @state = GameState::WIN
    end

    def draw!
      @state = GameState::DRAW
    end

    def advance_turn
      @next_player_index = (@next_player_index + 1) % players.length
    end

    def undo
      move = moves.pop
      return nil unless move

      move.undo
      @winner = nil
      @state = GameState::IN_PROGRESS
      @next_player_index = players.index(move.player) || 0
      move
    end

    private

    def validate_players!
      max_players = board.dimension - 1
      raise ArgumentError, "players must be between 2 and #{max_players}" unless players.size.between?(2, max_players)

      return if players.map(&:symbol).uniq.size == players.size

      raise ArgumentError, "each player must have a unique symbol"
    end
  end
end
