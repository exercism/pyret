use context starter2024

include file("leap.arr")

check "year not divisible by 4 is not a leap year":
  year = 2015
  expected = false

  leap(year) is expected
end

check "year divisible by 2, not divisible by 4 is not a leap year":
  year = 1970
  expected = false

  leap(year) is expected
end

check "year divisible by 4, not divisible by 100 is a leap year":
  year = 1996
  expected = true

  leap(year) is expected
end

check "year divisible by 4 and 5 is still a leap year":
  year = 1960
  expected = true

  leap(year) is expected
end

check "year divisible by 100, not divisible by 400 is not a leap year":
  year = 2100
  expected = false

  leap(year) is expected
end

check "year divisible by 100 but not by 3 is still not a leap year":
  year = 1900
  expected = false

  leap(year) is expected
end

check "year divisible by 400 is a leap year":
  year = 2000
  expected = true

  leap(year) is expected
end

check "year divisible by 400 but not by 125 is still a leap year":
  year = 2400
  expected = true

  leap(year) is expected
end

check "year divisible by 200, not divisible by 400 is not a leap year":
  year = 1800
  expected = false

  leap(year) is expected
end
