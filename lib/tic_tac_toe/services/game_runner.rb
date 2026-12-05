# frozen_string_literal: true

module TicTacToe
  # Application service that drives a game: asks players for moves, mutates the
  # board, checks for a winner, and reports results. The Game model stays pure.
  class GameRunner
    def initialize(game:, win_checker:, console:)
      @game = game
      @win_checker = win_checker
      @console = console
    end

    def play
      until game.over?
        display
        play_turn
      end

      display
      announce_result
    end

    def play_turn
      return nil unless game.in_progress?

      player = game.current_player
      console.say("Now #{player.name}'s turn (#{player.symbol}):")

      position = player.choose_move(game.board)
      return undo if position == :undo
      return nil unless position

      row, col = position
      return nil unless game.board.valid_move?(row, col)

      move = place_move(player, row, col)
      evaluate(player)
      game.advance_turn unless game.over?
      move
    end

    def undo
      move = game.undo
      unless move
        console.say("There is no move to undo.")
        return false
      end

      console.say("Undid #{move.player.name}'s move.")
      true
    end

    def display
      console.say(game.board.to_s)
    end

    private

    attr_reader :game, :win_checker, :console

    def place_move(player, row, col)
      cell = game.board.cell_at(row, col)
      previous_symbol = cell.symbol
      game.board.place(row, col, player.symbol)
      game.commit_move(Move.new(player, cell, previous_symbol))
    end

    def evaluate(player)
      if win_checker.winner?(game.board, player.symbol)
        game.win!(player)
      elsif game.board.full?
        game.draw!
      end
    end

    def announce_result
      if game.state == GameState::WIN
        console.say("#{game.winner.name} won the game!")
      else
        console.say("The game has been drawn.")
      end
    end
  end
end
