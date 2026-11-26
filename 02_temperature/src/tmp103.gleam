import atomvm_gleam/i2c.{type Bus}
import gleam/int
import gleam/result

const address = 0x70

const temperature_register = 0x00

/// TMP103A temperature in °C. Register 0x00 is one signed byte, 1 LSB = 1 °C.
pub fn read_celsius(bus: Bus) -> Result(Int, String) {
  case i2c.read_bytes(bus, address, temperature_register, 1) {
    Error(error) -> Error("TMP103 read failed: " <> i2c.error_to_string(error))
    Ok(<<celsius:signed-size(8)>>) -> Ok(celsius)
    Ok(_) -> Error("TMP103 read failed: unexpected payload")
  }
}

/// TMP103A temperature in °F.
pub fn read_fahrenheit(bus: Bus) -> Result(Float, String) {
  read_celsius(bus)
  |> result.map(fahrenheit)
}

/// Celsius to Fahrenheit.
pub fn fahrenheit(celsius: Int) -> Float {
  int.to_float(celsius) *. 1.8 +. 32.0
}
