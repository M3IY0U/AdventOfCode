ranges, numbers = File.read('input.txt').split("\n\n").map { |section| section.split("\n") }

ranges.map! { |l| l.split('-').map(&:to_i) }.map! { |a, b| (a..b) }

numbers.map!(&:to_i)

p(numbers.count { |n| ranges.any? { |r| r.include?(n) } })

def count_unique_numbers(ranges)
  events = []
  ranges.each do |r|
    events << [r.begin, 1]
    events << [r.end + 1, -1]
  end

  events.sort!

  total_count = 0
  active = 0
  prev_pos = nil

  events.each do |pos, delta|
    total_count += pos - prev_pos if active > 0 && prev_pos

    active += delta
    prev_pos = pos
  end

  total_count
end

p count_unique_numbers(ranges)
