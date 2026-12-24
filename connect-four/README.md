# Connect Four

A two-player, four-in-a-row console game in C on a 6 x 7 board. University project, evaluated Excellent.

- The board is a two-dimensional array accessed with pointer arithmetic.
- Moves into invalid or full columns are rejected.
- Wins are detected horizontally, vertically and on both diagonals.

## Run it

```bash
gcc connect_four.c -o connect_four
./connect_four
```
