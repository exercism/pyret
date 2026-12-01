use context starter2024

include file("clock.arr")

check "Create a new clock with an initial time -> on the hour":
  hour = 8
  minute = 0
  expected = "08:00"

  clock(hour, minute).normalize().to-string() is expected
end

check "Create a new clock with an initial time -> past the hour":
  hour = 11
  minute = 9
  expected = "11:09"

  clock(hour, minute).normalize().to-string() is expected
end

check "Create a new clock with an initial time -> midnight is zero hours":
  hour = 24
  minute = 0
  expected = "00:00"

  clock(hour, minute).normalize().to-string() is expected
end

check "Create a new clock with an initial time -> hour rolls over":
  hour = 25
  minute = 0
  expected = "01:00"

  clock(hour, minute).normalize().to-string() is expected
end

check "Create a new clock with an initial time -> hour rolls over continuously":
  hour = 100
  minute = 0
  expected = "04:00"

  clock(hour, minute).normalize().to-string() is expected
end

check "Create a new clock with an initial time -> sixty minutes is next hour":
  hour = 1
  minute = 60
  expected = "02:00"

  clock(hour, minute).normalize().to-string() is expected
end

check "Create a new clock with an initial time -> minutes roll over":
  hour = 0
  minute = 160
  expected = "02:40"

  clock(hour, minute).normalize().to-string() is expected
end

check "Create a new clock with an initial time -> minutes roll over continuously":
  hour = 0
  minute = 1723
  expected = "04:43"

  clock(hour, minute).normalize().to-string() is expected
end

check "Create a new clock with an initial time -> hour and minutes roll over":
  hour = 25
  minute = 160
  expected = "03:40"

  clock(hour, minute).normalize().to-string() is expected
end

check "Create a new clock with an initial time -> hour and minutes roll over continuously":
  hour = 201
  minute = 3001
  expected = "11:01"

  clock(hour, minute).normalize().to-string() is expected
end

check "Create a new clock with an initial time -> hour and minutes roll over to exactly midnight":
  hour = 72
  minute = 8640
  expected = "00:00"

  clock(hour, minute).normalize().to-string() is expected
end

check "Create a new clock with an initial time -> negative hour":
  hour = -1
  minute = 15
  expected = "23:15"

  clock(hour, minute).normalize().to-string() is expected
end

check "Create a new clock with an initial time -> negative hour rolls over":
  hour = -25
  minute = 0
  expected = "23:00"

  clock(hour, minute).normalize().to-string() is expected
end

check "Create a new clock with an initial time -> negative hour rolls over continuously":
  hour = -91
  minute = 0
  expected = "05:00"

  clock(hour, minute).normalize().to-string() is expected
end

check "Create a new clock with an initial time -> negative minutes":
  hour = 1
  minute = -40
  expected = "00:20"

  clock(hour, minute).normalize().to-string() is expected
end

check "Create a new clock with an initial time -> negative minutes roll over":
  hour = 1
  minute = -160
  expected = "22:20"

  clock(hour, minute).normalize().to-string() is expected
end

check "Create a new clock with an initial time -> negative minutes roll over continuously":
  hour = 1
  minute = -4820
  expected = "16:40"

  clock(hour, minute).normalize().to-string() is expected
end

check "Create a new clock with an initial time -> negative sixty minutes is previous hour":
  hour = 2
  minute = -60
  expected = "01:00"

  clock(hour, minute).normalize().to-string() is expected
end

check "Create a new clock with an initial time -> negative hour and minutes both roll over":
  hour = -25
  minute = -160
  expected = "20:20"

  clock(hour, minute).normalize().to-string() is expected
end

check "Create a new clock with an initial time -> negative hour and minutes both roll over continuously":
  hour = -121
  minute = -5810
  expected = "22:10"

  clock(hour, minute).normalize().to-string() is expected
end

check "Add minutes -> add minutes":
  hour = 10
  minute = 0
  value = 3
  expected = "10:03"

  clock(hour, minute).add(value).to-string() is expected
end

check "Add minutes -> add no minutes":
  hour = 6
  minute = 41
  value = 0
  expected = "06:41"

  clock(hour, minute).add(value).to-string() is expected
end

check "Add minutes -> add to next hour":
  hour = 0
  minute = 45
  value = 40
  expected = "01:25"

  clock(hour, minute).add(value).to-string() is expected
end

check "Add minutes -> add more than one hour":
  hour = 10
  minute = 0
  value = 61
  expected = "11:01"

  clock(hour, minute).add(value).to-string() is expected
end

check "Add minutes -> add more than two hours with carry":
  hour = 0
  minute = 45
  value = 160
  expected = "03:25"

  clock(hour, minute).add(value).to-string() is expected
end

check "Add minutes -> add across midnight":
  hour = 23
  minute = 59
  value = 2
  expected = "00:01"

  clock(hour, minute).add(value).to-string() is expected
end

check "Add minutes -> add more than one day (1500 min = 25 hrs)":
  hour = 5
  minute = 32
  value = 1500
  expected = "06:32"

  clock(hour, minute).add(value).to-string() is expected
end

check "Add minutes -> add more than two days":
  hour = 1
  minute = 1
  value = 3500
  expected = "11:21"

  clock(hour, minute).add(value).to-string() is expected
end

check "Subtract minutes -> subtract minutes":
  hour = 10
  minute = 3
  value = 3
  expected = "10:00"

  clock(hour, minute).subtract(value).to-string() is expected
end

check "Subtract minutes -> subtract to previous hour":
  hour = 10
  minute = 3
  value = 30
  expected = "09:33"

  clock(hour, minute).subtract(value).to-string() is expected
end

check "Subtract minutes -> subtract more than an hour":
  hour = 10
  minute = 3
  value = 70
  expected = "08:53"

  clock(hour, minute).subtract(value).to-string() is expected
end

check "Subtract minutes -> subtract across midnight":
  hour = 0
  minute = 3
  value = 4
  expected = "23:59"

  clock(hour, minute).subtract(value).to-string() is expected
end

check "Subtract minutes -> subtract more than two hours":
  hour = 0
  minute = 0
  value = 160
  expected = "21:20"

  clock(hour, minute).subtract(value).to-string() is expected
end

check "Subtract minutes -> subtract more than two hours with borrow":
  hour = 6
  minute = 15
  value = 160
  expected = "03:35"

  clock(hour, minute).subtract(value).to-string() is expected
end

check "Subtract minutes -> subtract more than one day (1500 min = 25 hrs)":
  hour = 5
  minute = 32
  value = 1500
  expected = "04:32"

  clock(hour, minute).subtract(value).to-string() is expected
end

check "Subtract minutes -> subtract more than two days":
  hour = 2
  minute = 20
  value = 3000
  expected = "00:20"

  clock(hour, minute).subtract(value).to-string() is expected
end

check "Compare two clocks for equality -> clocks with same time":
  clock1 = clock(15, 37)
  clock2 = clock(15, 37)

  clock1 is clock2
end

check "Compare two clocks for equality -> clocks a minute apart":
  clock1 = clock(15, 36)
  clock2 = clock(15, 37)

  clock1 is-not clock2
end

check "Compare two clocks for equality -> clocks an hour apart":
  clock1 = clock(14, 37)
  clock2 = clock(15, 37)

  clock1 is-not clock2
end

check "Compare two clocks for equality -> clocks with hour overflow":
  clock1 = clock(10, 37)
  clock2 = clock(34, 37)

  clock1 is clock2
end

check "Compare two clocks for equality -> clocks with hour overflow by several days":
  clock1 = clock(3, 11)
  clock2 = clock(99, 11)

  clock1 is clock2
end

check "Compare two clocks for equality -> clocks with negative hour":
  clock1 = clock(22, 40)
  clock2 = clock(-2, 40)

  clock1 is clock2
end

check "Compare two clocks for equality -> clocks with negative hour that wraps":
  clock1 = clock(17, 3)
  clock2 = clock(-31, 3)

  clock1 is clock2
end

check "Compare two clocks for equality -> clocks with negative hour that wraps multiple times":
  clock1 = clock(13, 49)
  clock2 = clock(-83, 49)

  clock1 is clock2
end

check "Compare two clocks for equality -> clocks with minute overflow":
  clock1 = clock(0, 1)
  clock2 = clock(0, 1441)

  clock1 is clock2
end

check "Compare two clocks for equality -> clocks with minute overflow by several days":
  clock1 = clock(2, 2)
  clock2 = clock(2, 4322)

  clock1 is clock2
end

check "Compare two clocks for equality -> clocks with negative minute":
  clock1 = clock(2, 40)
  clock2 = clock(3, -20)

  clock1 is clock2
end

check "Compare two clocks for equality -> clocks with negative minute that wraps":
  clock1 = clock(4, 10)
  clock2 = clock(5, -1490)

  clock1 is clock2
end

check "Compare two clocks for equality -> clocks with negative minute that wraps multiple times":
  clock1 = clock(6, 15)
  clock2 = clock(6, -4305)

  clock1 is clock2
end

check "Compare two clocks for equality -> clocks with negative hours and minutes":
  clock1 = clock(7, 32)
  clock2 = clock(-12, -268)

  clock1 is clock2
end

check "Compare two clocks for equality -> clocks with negative hours and minutes that wrap":
  clock1 = clock(18, 7)
  clock2 = clock(-54, -11513)

  clock1 is clock2
end

check "Compare two clocks for equality -> full clock and zeroed clock":
  clock1 = clock(24, 0)
  clock2 = clock(0, 0)

  clock1 is clock2
end
