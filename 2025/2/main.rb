# frozen_string_literal: true

def is_invalid?(id)
  return id.match?(/^(.+?)(?:\1)+$/) if $part2

  return false if id.length.odd?

  mid_index = id.length / 2
  left_half = id[0...mid_index]
  right_half = id[mid_index..]

  left_half == right_half
end

ranges = File.read('input.txt').split(',').map { |range| range.split('-').map(&:to_i) }

$part2 = false

sum = 0
ranges.each { |r| (r[0]..r[1]).each { |n| sum += n if is_invalid?(n.to_s) } }
puts sum

sum = 0
$part2 = true
ranges.each { |r| (r[0]..r[1]).each { |n| sum += n if is_invalid?(n.to_s) } }
puts sum
