# Connect Four

A two-player, four-in-a-row console game in C on a 6 x 7 board. University project, evaluated Excellent.

- The board is a two-dimensional array accessed with pointer arithmetic.
- Moves into invalid or full columns are rejected.
- Wins are detected horizontally, vertically and on both diagonals.

## Dropping a disc

```c
int dropDisc(char (*board)[COLS], int col, char symbol) {
    for (int i = ROWS - 1; i >= 0; i--) {
        if (*(*(board + i) + col) == '.') {
            *(*(board + i) + col) = symbol;
            return i;
        }
    }
    return -1;
}
```
