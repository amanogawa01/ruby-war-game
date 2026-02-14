require_relative "../cards/deck"
require_relative "../players/player"
require_relative "../stats/statistics"

class WarGame
  MAX_ROUNDS = 10_000

  def initialize
    deck = Deck.new

    puts "Enter name for Player 1:"
    name1 = gets.chomp
    name1 = "Player 1" if name1.empty?

    puts "Enter name for Player 2:"
    name2 = gets.chomp
    name2 = "Player 2" if name2.empty?

    hand1, hand2 = deck.deal

    @player1 = Player.new(name1, hand1)
    @player2 = Player.new(name2, hand2)

    @stats = Statistics.new
    @round = 0
  end
  def play_game
    return end_game unless continue_game?

    @round += 1
    @stats.record_round

    puts "\n--- Round #{@round} ---"
    puts "#{@player1.name}: #{@player1.card_count} cards"
    puts "#{@player2.name}: #{@player2.card_count} cards"

    play_round

    play_game
  end

  private
  def play_round(spoils = [])
    return unless players_have_cards?

    card1 = @player1.draw
    card2 = @player2.draw

    spoils += [card1, card2]

    puts "#{@player1.name} plays #{card1}"
    puts "#{@player2.name} plays #{card2}"

    if card1.value > card2.value
      resolve_win(@player1, spoils)
    elsif card2.value > card1.value
      resolve_win(@player2, spoils)
    else
      handle_war(spoils)
    end
  end
  def handle_war(spoils)
    puts "🔥 WAR!"

    @stats.start_war(@round)

    3.times do
      spoils << @player1.draw if @player1.has_cards?
      spoils << @player2.draw if @player2.has_cards?
    end

    play_round(spoils)
  end
  def resolve_win(player, spoils)
    player.add_cards(spoils.shuffle)
    @stats.record_win(player.name)
    @stats.end_war

    puts "#{player.name} wins the round!"
  end
  def continue_game?
    players_have_cards? && @round < MAX_ROUNDS
  end

  def players_have_cards?
    @player1.has_cards? && @player2.has_cards?
  end
  def end_game
    winner =
      if @player1.has_cards?
        @player1.name
      else
        @player2.name
      end

    puts "\n🏆 #{winner} wins the GAME!"
    @stats.report([@player1, @player2])
  end
end
