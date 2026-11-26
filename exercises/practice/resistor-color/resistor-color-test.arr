use context starter2024

include file("resistor-color.arr")

check "Color codes -> Black":
  color = "black"
  expected = 0

  color-code(color) is expected
end

check "Color codes -> White":
  color = "white"
  expected = 9

  color-code(color) is expected
end

check "Color codes -> Orange":
  color = "orange"
  expected = 3

  color-code(color) is expected
end

check "Colors":
  expected = [list: "black", "brown", "red", "orange", "yellow", "green", "blue", "violet", "grey", "white"]

  colors() is expected
end
