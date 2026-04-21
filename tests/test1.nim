
import std/unittest

import pytime_utils
import pytime_utils/ops

test "converts seconds to nanoseconds":
  var value: PyTime
  value.fromSecondsObject(2, prRoundUp)
  check value == 2 * SEC_TO_NS

test "rounds fractional seconds down":
  var value: PyTime
  value.fromSecondsObject(1.4, prFLoor)
  check value == 1_400_000_000

test "adds PyTime values":
  check add(5, 5) == 10
