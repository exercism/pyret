use context starter2024

include file("pascals-triangle.arr")

check "zero rows":
  count = 0
  expected = [list:
  ]

  rows(count) is expected
end

check "single row":
  count = 1
  expected = [list:
    [list: 1]
  ]

  rows(count) is expected
end

check "two rows":
  count = 2
  expected = [list:
    [list: 1],
    [list: 1, 1]
  ]

  rows(count) is expected
end

check "three rows":
  count = 3
  expected = [list:
    [list: 1],
    [list: 1, 1],
    [list: 1, 2, 1]
  ]

  rows(count) is expected
end

check "four rows":
  count = 4
  expected = [list:
    [list: 1],
    [list: 1, 1],
    [list: 1, 2, 1],
    [list: 1, 3, 3, 1]
  ]

  rows(count) is expected
end

check "five rows":
  count = 5
  expected = [list:
    [list: 1],
    [list: 1, 1],
    [list: 1, 2, 1],
    [list: 1, 3, 3, 1],
    [list: 1, 4, 6, 4, 1]
  ]

  rows(count) is expected
end

check "six rows":
  count = 6
  expected = [list:
    [list: 1],
    [list: 1, 1],
    [list: 1, 2, 1],
    [list: 1, 3, 3, 1],
    [list: 1, 4, 6, 4, 1],
    [list: 1, 5, 10, 10, 5, 1]
  ]

  rows(count) is expected
end

check "ten rows":
  count = 10
  expected = [list:
    [list: 1],
    [list: 1, 1],
    [list: 1, 2, 1],
    [list: 1, 3, 3, 1],
    [list: 1, 4, 6, 4, 1],
    [list: 1, 5, 10, 10, 5, 1],
    [list: 1, 6, 15, 20, 15, 6, 1],
    [list: 1, 7, 21, 35, 35, 21, 7, 1],
    [list: 1, 8, 28, 56, 70, 56, 28, 8, 1],
    [list: 1, 9, 36, 84, 126, 126, 84, 36, 9, 1]
  ]

  rows(count) is expected
end
