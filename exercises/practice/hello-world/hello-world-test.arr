use context starter2024

include file("hello-world.arr")

check "Say Hi!":
  expected = "Hello, World!"

  hello() is expected
end
