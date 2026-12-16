class FoggyForest

  def initialize(filename)
    @lines = File.readlines(filename, chomp: true)
  end

  def count_squares
 
    num_squares = 0

    @lines.each_with_index do |line, line_num|
      line.chars.each_with_index do |c, top_left|
        if c == "#"
          line.chars[(top_left + 1)..(line.chars.count - 1)].each_with_index do |c2, top_right|
            if c2 == "#"
              # puts "top_left = #{top_left} top_right = #{top_left + top_right + 1} line_num = #{line_num} num_squares = #{num_squares}"
              num_squares += 1 if is_a_square?(top_left, top_left + top_right + 1, line_num)
            end
          end
        end
      end
    end
    num_squares
  end

  private

  def is_a_square?(top_left, top_right, line_num)
    if line_num + (top_right - top_left) >= @lines.count
      false
    elsif @lines[line_num + (top_right - top_left)].chars[top_left] == "#" &&
      @lines[line_num + (top_right - top_left)].chars[top_right] == "#"
      true
    else
      false
    end
  end

end

ff = FoggyForest.new("input.txt").count_squares
