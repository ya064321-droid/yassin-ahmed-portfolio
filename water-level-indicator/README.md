# Water Level Indicator

A circuit that shows three water levels with two float sensors, logic gates and three LEDs, without a microcontroller. University project, evaluated Excellent.

![Working prototype](images/prototype.png)

| Level | LED | Logic (L = lower sensor, U = upper sensor) |
|---|---|---|
| Empty | Red | NOT L |
| Half full | Yellow | L AND (NOT U) |
| Full | Green | U |

![Logic diagram](images/logic-diagram.png)

Tinkercad simulation:

![Tinkercad simulation](images/tinkercad.png)
