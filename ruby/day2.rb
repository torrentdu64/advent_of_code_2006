input = <<~INPUT
roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv
INPUT

input = input.strip.chars

pattern = [ "r" , "o", "y", "g", "b", "v" ]

# distances = { # Part 1
#    "r": 1,
#    "o": 2,
#    "y": 3,
#    "g": 4,
#    "b": 5,
#    "v": 6,
# }


# instructions = DATA.readlines.first.chars.each

# bucket = 0
# count = 0
# i = instructions.next

# pattern.rotate.cycle do |p| # fucking rotate
#   count +=1

#   if p != i
#     next
#   else
#    bucket += count
#    i = instructions.next
#    count = 0
#   end
 
#   rescue StopIteration
#     break
# end

# part 2
pile = DATA.readlines.first.chomp.chars.tally
from = pattern.index("r")   # robot starts on red
bucket = 0

while pile.values.sum > 0
  # 1. pick the letter with the longest move
  letters_left = pile.select { |_letter, n| n > 0 }.keys
  best = letters_left.max_by do |letter|
    distance = (pattern.index(letter) - from) % 6
    distance == 0 ? 6 : distance
  end

  # 2. add that move
  distance = (pattern.index(best) - from) % 6
  distance = 6 if distance == 0
  bucket += distance

  # 3. the letter leaves the pile
  pile[best] -= 1

  # 4. robot now stands on that color
  from = pattern.index(best)
end



p "Result"
p bucket



__END__
gorbbogrvgvbgbroobvrrbrvgobboborobbgrbbgrooobovbbgobrbrobrrbrboooorvrrborogvgrbobbovgboogorbbobbvobvrbgvroogvrogbgrvggrbvrovrbgbovorbgovbvobvbrbgogrovbobobgobgovgvovvvgvvvrrrbbggbgvooovvbgroggoboobvvbgbboorobvbvobgbbbbvrbobgbvrrbbrrvvboobvrbgvbobovobgovvgbvgvovbggvvovrggbrrborggrbrrorvogbrobrggoorogvgbrvbobogggoborrggrgbvobbogobgvovbvvvobvorvgobrbogorovbgvvbbobbgrrogrogbrrggoorovbbboobvvoorvggbbogovbbovgbrovgobvgrrrovgogggbobbooovvbbbrgogobggoovgrbbvgvbogrggogbrvogvbgbbrvvvvbboorboorrbbgorbgorrorrvgoobbbvbooooggvborgbgggbgorogbvbgogvvbobvbbbbogogvvovgvrbggbggrovooooobvbbgboobobvbvgrogovbbvbvrbgovoorbogorbrobggrggooovbbbrogbvgoboorgvbrogoogrgrgoovorororbvorvvrggbbvbrgvboovovrborggrbvbbgboooogvbborrrbvvrvrrrogvborobvrboorrrgbogooogorbrbbgrvgvbbvrvbbgovggrogbvbbbgvgroogoovbbbvvoorvvorroobobvoogbrorrobovgobbgbovbroovvggvroggovbbbvvbbovogogbgoogrgbvbrrogvvororvrbgoovbrrgobvoobvgoogrvborbgbbgrorbgvoorgoboobgvvvvgvbbbovobroorvgbbbbovgbvbvgrgbvbovbrbgbbrvvrgrgooooorbbobgorvgoogvgrrovvrbobrbbvrgbrvrvrvgboobvrrbgbvggggoovbbbbrovvbgbroboboborggbrgbgobrogboorrrbbvgvboorr