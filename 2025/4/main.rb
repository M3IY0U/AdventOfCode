# frozen_string_literal: true

$grid = File.readlines('input.txt', chomp: true).map { |l| l.split('') }

$rolls = []

def check(x, y)
  return if $grid[x][y] != '@'

  count = 0

  directions = [[1, 0], [0, 1], [-1, 0], [0, -1], [1, 1], [1, -1], [-1, 1], [-1, -1]]

  directions.each do |dx, dy|
    next if x + dx < 0 || x + dx >= $grid.length
    next if y + dy < 0 || y + dy >= $grid[0].length

    count += 1 if $grid[x + dx][y + dy] == '@'
  end

  count < 4
end

loop do
  $current_rolls = $rolls.length

  (0..($grid.length - 1)).each do |x|
    (0..($grid[0].length - 1)).each do |y|
      $rolls << [x, y] if check(x, y)
    end
  end

  p $rolls.length

  $rolls.each do |x, y|
    $grid[x][y] = '.'
  end

  break if $current_rolls == $rolls.length
end
