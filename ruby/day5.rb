require "set"

# One button press. Takes the current screen and a button, returns the new screen.
def press(screen, btn)
  case btn
  when /\A\d+\z/
    # [A]: appends A. If the screen was 0, it is replaced with A.
    if screen.zero?
      btn.to_i
    else
      (screen.to_s + btn).to_i
    end
  when /\*\d/
    # [*A]: multiplies by A.
    screen * btn[1..].to_i
  when /\/\d/
    # [/A]: divides by A, rounded down.
    screen / btn[1..].to_i
  when /->/
    # [A->B]: replaces every A in the digits with B.
    l, r = btn.split(/->/)
    screen.to_s.gsub(l, r).to_i
  when /oct/
    # [oct]: replaces the value with the digits of its octal form.
    screen.to_s(8).to_i
  when /bksp/
    # [bksp]: removes the rightmost digit. One digit becomes 0.
    screen.to_s.length == 1 ? 0 : screen.to_s[...-1].to_i
  end
end

buttons = DATA.read.scan(/\[(.*?)\]/).flatten

# Part 1: every number reachable in at most 3 presses.
reachable = Set.new
(0..3).each do |n|
  buttons.repeated_permutation(n).each do |seq|
    screen = 0
    seq.each { |btn| screen = press(screen, btn) }
    reachable << screen
  end
end

p reachable.sum

# Part 2: any number of presses, but the screen shows at most 4 digits.
seen = Set.new([0])   # every number found so far
queue = [0]           # numbers found but not explored yet

until queue.empty?
  screen = queue.shift                    # take a number not explored yet
  buttons.each do |btn|
    value = press(screen, btn)            # try every button on it
    next if value > 9999                  # over 4 digits: the button does nothing
    queue << value if seen.add?(value)    # add? gives nil when the number is already known
  end
end

p seen.sum

__END__
[*8] [8] [oct] [/2] [*9] [1->9] [0->9] [bksp] [2]
