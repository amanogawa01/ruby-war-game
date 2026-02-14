class Statistics
  attr_reader :rounds, :wars, :longest_war, :longest_war_round

  def initialize
    @rounds = 0
    @wars = 0
    @current_war_depth = 0
    @longest_war = 0
    @longest_war_round = nil
    @wins = Hash.new(0)
  end
  def record_round
    @rounds += 1
  end
  def start_war(current_round)
    @wars += 1
    @current_war_depth += 1

    if @current_war_depth > @longest_war
      @longest_war = @current_war_depth
      @longest_war_round = current_round
    end
  end

  def end_war
    @current_war_depth = 0
  end
  def record_win(player_name)
    @wins[player_name] += 1
  end
  def report(players)
    puts "\n===== GAME STATISTICS ====="
    puts "Total rounds: #{@rounds}"
    puts "Total wars: #{@wars}"
    puts "Longest war chain: #{@longest_war}"

    if @longest_war_round
      puts "Longest war occurred on round: #{@longest_war_round}"
    end

    puts "\nWin Rates:"
    players.each do |player|
      wins = @wins[player.name]
      rate = @rounds.zero? ? 0 : (wins.to_f / @rounds * 100).round(2)
      puts "#{player.name}: #{wins} wins (#{rate}%)"
    end
  end
end
