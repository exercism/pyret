use context starter2024

include file("difference-of-squares.arr")

check "Square the sum of the numbers up to the given number -> square of sum 1":
  number = 1
  expected = 1

  square-of-sum(number) is expected
end

check "Square the sum of the numbers up to the given number -> square of sum 5":
  number = 5
  expected = 225

  square-of-sum(number) is expected
end

check "Square the sum of the numbers up to the given number -> square of sum 100":
  number = 100
  expected = 25502500

  square-of-sum(number) is expected
end

check "Sum the squares of the numbers up to the given number -> sum of squares 1":
  number = 1
  expected = 1

  sum-of-squares(number) is expected
end

check "Sum the squares of the numbers up to the given number -> sum of squares 5":
  number = 5
  expected = 55

  sum-of-squares(number) is expected
end

check "Sum the squares of the numbers up to the given number -> sum of squares 100":
  number = 100
  expected = 338350

  sum-of-squares(number) is expected
end

check "Subtract sum of squares from square of sums -> difference of squares 1":
  number = 1
  expected = 0

  difference-of-squares(number) is expected
end

check "Subtract sum of squares from square of sums -> difference of squares 5":
  number = 5
  expected = 170

  difference-of-squares(number) is expected
end

check "Subtract sum of squares from square of sums -> difference of squares 100":
  number = 100
  expected = 25164150

  difference-of-squares(number) is expected
end
