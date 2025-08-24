# Caesar Cypher:
# Implement a Caesar Cypher that takes in a string and the shift factor and then
# outputs the modified string using a right shift
#
# This script takes into account special symbols, spaces and case.

def caesar_cypher(string, shift)
  out_msg = ''
  alphabet = ('a'..'z').to_a
  string.each_char do |char|
    # The result of the if/else is appended directly to the output string
    out_msg << if alphabet.include?(char.downcase)
                 shifted_char = alphabet[(alphabet.index(char.downcase) + shift) % alphabet.length]
                 char == char.downcase ? shifted_char : shifted_char.upcase
               else
                 char
               end
  end
  out_msg
end
