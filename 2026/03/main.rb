$grid = File.readlines('input.txt').map { |line| line.chomp.split('') }

def is_within_bounds?(x, y)
  x >= 0 && x < $grid[0].size && y >= 0 && y < $grid.size
end

def check_square(x, y)
  return 0 unless is_within_bounds?(x, y)
  return 0 if $grid[x][y] != '#'

  count = 0

  (1...$grid.size).each do |i|
    next if !is_within_bounds?(x + i, y + i) || !is_within_bounds?(x, y + i) || !is_within_bounds?(x + i, y)

    count += 1 if $grid[x][y + i] == '#' && $grid[x + i][y] == '#' && $grid[x + i][y + i] == '#'
  end

  count
end

squares = 0

(0...$grid[0].size).each do |x|
  (0...$grid.size).each do |y|
    squares += check_square(x, y)
  end
end

p squares

def is_rotated_square?(x, y, size, rotation)
  p1 = [x, y]
  p2 = [x + rotation, y + size]
  p3 = [x + size, y - rotation]
  p4 = [x + size + rotation, y + size - rotation]

  gridsize = [$grid.size, $grid[0].size]

  if p2[0] >= gridsize[0] || p2[1] >= gridsize[1] || p2[0] < 0 || p2[1] < 0 ||
     p3[0] >= gridsize[0] || p3[1] >= gridsize[1] || p3[0] < 0 || p3[1] < 0 ||
     p4[0] >= gridsize[0] || p4[1] >= gridsize[1] || p4[0] < 0 || p4[1] < 0
    return false
  end

  $grid[p1[0]][p1[1]] == '#' &&
    $grid[p2[0]][p2[1]] == '#' &&
    $grid[p3[0]][p3[1]] == '#' &&
    $grid[p4[0]][p4[1]] == '#'
end

max_size = [$grid.size, $grid[0].size].min
rotated_squares = 0

0.upto($grid.size - 1) do |x|
  0.upto($grid[0].size - 1) do |y|
    next if $grid[x][y] != '#'

    1.upto(max_size) do |size|
      0.upto(max_size - 1) do |rotation|
        rotated_squares += 1 if is_rotated_square?(x, y, size, rotation)
      end
    end
  end
end

p rotated_squares
