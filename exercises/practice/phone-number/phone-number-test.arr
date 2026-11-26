use context starter2024

include file("phone-number.arr")

check "cleans the number":
  phrase = "(223) 456-7890"
  expected = "2234567890"

  clean(phrase) is expected
end

check "cleans numbers with dots":
  phrase = "223.456.7890"
  expected = "2234567890"

  clean(phrase) is expected
end

check "cleans numbers with multiple spaces":
  phrase = "223 456   7890   "
  expected = "2234567890"

  clean(phrase) is expected
end

check "invalid when 9 digits":
  phrase = "123456789"

  clean(phrase) raises "must not be fewer than 10 digits"
end

check "invalid when 11 digits does not start with a 1":
  phrase = "22234567890"

  clean(phrase) raises "11 digits must start with 1"
end

check "valid when 11 digits and starting with 1":
  phrase = "12234567890"
  expected = "2234567890"

  clean(phrase) is expected
end

check "valid when 11 digits and starting with 1 even with punctuation":
  phrase = "+1 (223) 456-7890"
  expected = "2234567890"

  clean(phrase) is expected
end

check "invalid when more than 11 digits":
  phrase = "321234567890"

  clean(phrase) raises "must not be greater than 11 digits"
end

check "invalid with letters":
  phrase = "523-abc-7890"

  clean(phrase) raises "letters not permitted"
end

check "invalid with punctuations":
  phrase = "523-@:!-7890"

  clean(phrase) raises "punctuations not permitted"
end

check "invalid if area code starts with 0":
  phrase = "(023) 456-7890"

  clean(phrase) raises "area code cannot start with zero"
end

check "invalid if area code starts with 1":
  phrase = "(123) 456-7890"

  clean(phrase) raises "area code cannot start with one"
end

check "invalid if exchange code starts with 0":
  phrase = "(223) 056-7890"

  clean(phrase) raises "exchange code cannot start with zero"
end

check "invalid if exchange code starts with 1":
  phrase = "(223) 156-7890"

  clean(phrase) raises "exchange code cannot start with one"
end

check "invalid if area code starts with 0 on valid 11-digit number":
  phrase = "1 (023) 456-7890"

  clean(phrase) raises "area code cannot start with zero"
end

check "invalid if area code starts with 1 on valid 11-digit number":
  phrase = "1 (123) 456-7890"

  clean(phrase) raises "area code cannot start with one"
end

check "invalid if exchange code starts with 0 on valid 11-digit number":
  phrase = "1 (223) 056-7890"

  clean(phrase) raises "exchange code cannot start with zero"
end

check "invalid if exchange code starts with 1 on valid 11-digit number":
  phrase = "1 (223) 156-7890"

  clean(phrase) raises "exchange code cannot start with one"
end
