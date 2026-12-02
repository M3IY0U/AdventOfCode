input = File.readlines('input.txt', chomp: true)

$operations = input.delete_at(-1).split
$numbers = input.map(&:split)

$max_lengths = $numbers.transpose.map { |col| col.map { |n| n.length }.max }
$whitespace_columns = []

$operations.size.times do |j|
  column = []
  $numbers.size.times do |i|
    take = $max_lengths[j]
    column << input[i].slice!(0, take)
    input[i].slice!(0)
  end

  $whitespace_columns << column
end

# Part 1
grand_total = 0
$numbers.transpose.each_with_index { |a, i| grand_total += a.map(&:to_i).reduce($operations[i] == '*' ? :* : :+) }
p grand_total

def calc_p2(index)
  operands = $whitespace_columns[index]
  operator = $operations[index]
  final_numbers = []
  max_length = $max_lengths[index] - 1

  max_length.downto(0) do |i|
    cur = ''
    operands.length.times do |j|
      cur += operands[j][i] || '0'
    end
    final_numbers << cur
  end

  final_numbers.map(&:to_i).reduce(operator == '*' ? :* : :+)
end

# Part 2
grand_total = 0
$operations.size.times { |i| grand_total += calc_p2(i) }
p grand_total
