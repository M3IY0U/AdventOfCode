lines = File.readlines('input.txt', chomp: true)
out = Hash.new(0)
lines.each_with_object(out) { |m, h| h[m] += 1 }

p out.sort_by { |_k, v| -v }.map { |k, _v| k.to_i }.take(3).inject(:*)

p out.sort_by { |_k, v| v }.map { |k, _v| k.to_i }.take(3).inject(:*)
