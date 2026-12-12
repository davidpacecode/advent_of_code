#!/home/dsp2/.local/share/mise/installs/ruby/latest/bin/ruby

class DustyShed

  def initialize(filename)
    @ids = File.read(filename).split("\n")
  end

  def product_of_top_or_bottom_3(top_or_bottom)

    frequencies = Hash.new

    @ids.uniq.each do |id|
      frequencies[id] = @ids.count(id)
    end

    product = 1
    if top_or_bottom == "top"
      ids = frequencies.values.max(3)
    else
      ids = frequencies.values.min(3)
    end

    frequencies.each do |f|
      if ids.include?(f[1])
        product *= f[0].to_i
      end
    end

    product
  end
end

puts DustyShed.new("input.txt").product_of_top_or_bottom_3("top")
puts DustyShed.new("input.txt").product_of_top_or_bottom_3("bottom")

