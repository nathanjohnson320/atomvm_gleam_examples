import gleeunit
import tmp103

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn fahrenheit_test() {
  assert tmp103.fahrenheit(0) == 32.0
  assert tmp103.fahrenheit(24) == 75.2
}
