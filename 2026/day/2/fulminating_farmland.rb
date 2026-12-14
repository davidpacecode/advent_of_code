class FulminatingFarmland

  WAYPOINTS = ['r', 'o', 'y', 'g', 'b', 'v']

  def initialize
    @instructions = File.read("instructions.txt").strip
  end

  def distance_traveled

    distance = 0
    posn = 0
    @instructions.each_char do |c|
      next_posn = (posn + 1) % 6
      until WAYPOINTS[next_posn] == c
        next_posn = (next_posn + 1) % 6
      end
      if next_posn > posn
        distance += (next_posn - posn)
      elsif next_posn < posn
        distance += (WAYPOINTS.count - (posn - next_posn))
      else
        distance += 6
      end
      posn = next_posn
    end
    distance
  end

  def max_distance

    instructions = @instructions.chars
    distance = 0
    posn = 0

    until instructions.count == 0
      6.downto(1) do |i|
        next_posn = (posn + i) % 6
        if instructions.include?(WAYPOINTS[next_posn])
          posn = next_posn
          distance += i
          index = instructions.index(WAYPOINTS[posn])
          instructions.delete_at(index)
          break
        end
      end
    end
    distance
  end
end

puts FulminatingFarmland.new.distance_traveled
puts FulminatingFarmland.new.max_distance
