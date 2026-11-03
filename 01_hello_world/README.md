# Exercise 1: console hello world

Prints a hello message on the serial console in a loop.

## ESP32 (badge)

First-time AtomVM install (once per board). `info` shows which `--port` (or
Pico volume) to use:

```sh
gleam run -m orbital info
gleam run -m orbital install
```

```sh
gleam run -m orbital flash esp32
gleam run -m orbital monitor
```

## Raspberry Pi Pico / Pico 2

Run `gleam run -m orbital info` to see the BOOTSEL volume or Pico serial port.
Put the board in BOOTSEL (hold BOOT, plug in or tap RESET). On macOS the volume is
`/Volumes/RPI-RP2` (Pico) or `/Volumes/RP2350` (Pico 2).

First-time AtomVM install (once per board) — answer `y` at the prompt.
Classic Pico stable releases are VM-only; use a combined prerelease so `lib.avm`
is present:

```sh
# Pico 2 / Pico 2 W
gleam run -m orbital install pico --board pico2 --pico-path /Volumes/RP2350

# Pico / Pico W (combined includes atomvmlib)
gleam run -m orbital install pico --board pico --version v0.7.0-alpha.1 \
  --pico-path /Volumes/RPI-RP2
```

Then flash and monitor. With `picotool` installed, flash works from app mode
(no second BOOTSEL). Otherwise put the board in BOOTSEL again and pass
`--pico-path`:

```sh
gleam run -m orbital flash pico
# or without picotool:
# gleam run -m orbital flash pico --pico-path /Volumes/RPI-RP2

gleam run -m orbital monitor pico -t 0
```

If another USB serial device is plugged in (for example a Keyboardio), pass the
Pico port explicitly:

```sh
gleam run -m orbital monitor pico --port /dev/cu.usbmodem83201 -t 0
```

Open the monitor within about 20 seconds of boot (or unplug/replug while it is
running) so AtomVM attaches the USB console.
