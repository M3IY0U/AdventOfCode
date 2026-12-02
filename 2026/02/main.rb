input = File.read('input.txt', chomp: true).split('')
WAYPOINTS = 'roygbv'.split('')

=begin silly
def get_waypoint_distance(wp)
  count = 0
  while true
    $waypoints.rotate!
    count += 1
    break if $waypoints.first == wp
  end

  count
end
=end

def get_waypoint_distance(current, target)
  current_index = WAYPOINTS.find_index(current) + 1
  target_index = WAYPOINTS.find_index(target) + 1
  
  if current_index < target_index
    (target_index - current_index).abs
  else
    6 - (current_index - target_index).abs
  end

end

def get_distance(input)
  count = 0
  current = 'r'
  input.each do |c|
    count += get_waypoint_distance(current, c)
    current = c
  end

  count
end

# Part 1

p get_distance(input)

# Part 2

new_input = []
og_input = input.clone

input.each do
  values = og_input.map{ |c| get_waypoint_distance('r', c) }  
  index = values.index(values.max)

  puts "\n#{og_input.join(' ')}\n#{values.join(' ')}\nselected #{index} -> #{og_input[index]}\n"

  new_input.push(og_input[index])
  og_input.delete_at(index)
end

p get_distance(new_input)
