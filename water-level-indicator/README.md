# Water Level Indicator

A circuit that shows three water levels with two float sensors, logic gates and three LEDs, without a microcontroller. University project, evaluated Excellent.

![Working prototype](images/prototype.png)

| Level | LED | Logic (L = lower sensor, U = upper sensor) |
|---|---|---|
| Empty | Red | NOT L |
| Half full | Yellow | L AND (NOT U) |
| Full | Green | U |

![Logic diagram](images/logic-diagram.png)

## How it was built

- Float switches with 10 kΩ pull-down resistors detect the water.
- A 74HC08 (AND) and a 74HC14 (NOT) drive the LEDs through 330 Ω and 270 Ω resistors.
- A 9 V battery and a 5 V regulator power the circuit.

The logic was designed first, simulated in Tinkercad, then assembled on a breadboard and tested with water in a plastic bottle.

## Tinkercad simulation

Slide switches stand in for the float switches.

Empty, red LED on:

![Simulation of an empty tank](images/simulation-empty.png)

Half full, yellow LED on:

![Simulation of a half full tank](images/simulation-half-full.png)

Full, green LED on:

![Simulation of a full tank](images/simulation-full.png)
