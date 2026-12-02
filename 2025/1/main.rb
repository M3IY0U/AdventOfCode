# frozen_string_literal: true

lines = File.read('input.txt').split("\n")
r = 0
current = 50

lines.each do |line|
  dir = line[0] == "L" ? -1 : 1
  amount = line[1..].to_i
  current = (current + dir * amount) % 100
  r +=1 if current == 0
end

# puts r

current = 50
p2 = 0

lines.each do |line|
  dir = line[0] == "L" ? -1 : 1
  amount = line[1..].to_i

  (1..amount).each do
    current = (current + dir) % 100
    p2 +=1 if current == 0
  end
end

puts p2