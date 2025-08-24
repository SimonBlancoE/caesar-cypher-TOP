# Caesar Cipher Function in Ruby

This script provides a single Ruby function, `caesar_cypher`, that implements the Caesar cipher. It takes a string and an integer (the shift factor) as input and returns a new string with each letter shifted by the specified amount.

-----

## How It Works

The function processes the input string character by character to build the encrypted output.

1.  **Character Check**: It first determines if a character is a letter. If not (e.g., a space, number, or punctuation), the character is added to the output unchanged.
2.  **Case Preservation**: Before any calculations, the function checks and remembers if the original letter is uppercase or lowercase.
3.  **Index Calculation**: It converts the letter to lowercase and finds its numerical position (index) in the alphabet (from 0 for 'a' to 25 for 'z').
4.  **Shifting with Wrap-around**: The shift factor is added to the letter's index. The **modulo (`%`) operator** is then used to ensure the result "wraps around" the 26-letter alphabet. For example, a 'z' (index 25) shifted by 3 becomes `(25 + 3) % 26 = 2`, which corresponds to 'c'.
5.  **Final Output**: The new character is retrieved from the alphabet. If the original character was uppercase, the new character is converted to uppercase before being added to the final string.
