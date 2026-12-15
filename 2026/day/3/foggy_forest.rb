class FoggyForest

  def initialize(filename)
    @lines = File.readlines(filename, chomp: true)
  end

  def count_squares
  
    @lines.each do |line|
      line.chars.each_with_index do |c, top_left|
        if c == "#"
          line.chars[(top_left + 1)..(line.chars.count - 1)].each_with_index do |c2, top_right|
            if c2 == "#"
              puts "top_left = #{top_left} top_right = #{top_left + top_right + 1}"
            end
          end
        end
      end
    end

  end
end

ff = FoggyForest.new("input.txt").count_squares
