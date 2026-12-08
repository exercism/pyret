use context starter2024

include file("queen-attack.arr")

check "Test creation of Queens with valid and invalid positions -> queen with a valid position":
  queen(2, 2) does-not-raise
end

check "Test creation of Queens with valid and invalid positions -> queen must have positive row":
  queen(-2, 2) raises "" # matches any exception message
end

check "Test creation of Queens with valid and invalid positions -> queen must have row on board":
  queen(8, 4) raises "" # matches any exception message
end

check "Test creation of Queens with valid and invalid positions -> queen must have positive column":
  queen(2, -2) raises "" # matches any exception message
end

check "Test creation of Queens with valid and invalid positions -> queen must have column on board":
  queen(4, 8) raises "" # matches any exception message
end

check "Test the ability of one queen to attack another -> cannot attack":
  white-queen = queen(2, 4)
  black-queen = queen(6, 6)
  expected = false

  white-queen.can-attack(black-queen) is expected
end

check "Test the ability of one queen to attack another -> can attack on same row":
  white-queen = queen(2, 4)
  black-queen = queen(2, 6)
  expected = true

  white-queen.can-attack(black-queen) is expected
end

check "Test the ability of one queen to attack another -> can attack on same column":
  white-queen = queen(4, 5)
  black-queen = queen(2, 5)
  expected = true

  white-queen.can-attack(black-queen) is expected
end

check "Test the ability of one queen to attack another -> can attack on first diagonal":
  white-queen = queen(2, 2)
  black-queen = queen(0, 4)
  expected = true

  white-queen.can-attack(black-queen) is expected
end

check "Test the ability of one queen to attack another -> can attack on second diagonal":
  white-queen = queen(2, 2)
  black-queen = queen(3, 1)
  expected = true

  white-queen.can-attack(black-queen) is expected
end

check "Test the ability of one queen to attack another -> can attack on third diagonal":
  white-queen = queen(2, 2)
  black-queen = queen(1, 1)
  expected = true

  white-queen.can-attack(black-queen) is expected
end

check "Test the ability of one queen to attack another -> can attack on fourth diagonal":
  white-queen = queen(1, 7)
  black-queen = queen(0, 6)
  expected = true

  white-queen.can-attack(black-queen) is expected
end

check "Test the ability of one queen to attack another -> cannot attack if falling diagonals are only the same when reflected across the longest falling diagonal":
  white-queen = queen(4, 1)
  black-queen = queen(2, 5)
  expected = false

  white-queen.can-attack(black-queen) is expected
end
