

input = <<~INPUT
Seed: abcde
Password start: 60
Password length: 8
INPUT

require "debug"

input = input.split("\n")

# input  = DATA.readlines(chomp: true)

seed = ''
start = 0
p_length = 0

input.each do |i|
  if i.match?(/Seed: /)
    seed = i.sub(/Seed: /, "")
  end
  if i.match?(/start: /)
    start = i.sub(/Password start: /, "").to_i
  end
  if i.match?(/length: /)
    p_length = i.sub(/Password length: /, "").to_i
  end
end

f_pwd=seed
start.times do
  cursor = 1

end

p f_pwd




__END__
Seed: vnjqwtdb
Password start: 1683
Password length: 16