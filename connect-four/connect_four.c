#include <stdio.h>
#define ROWS 6
#define COLS 7
/* Initialize the game board */
void initializeBoard(char (*board)[COLS]) {
    for (int i = 0; i < ROWS; i++) {
        for (int j = 0; j < COLS; j++) {
            *(*(board + i) + j) = '.';
        }
    }
}
/* Display the board */
void displayBoard(char (*board)[COLS]) {
    for (int i = 0; i < ROWS; i++) {
        for (int j = 0; j < COLS; j++) {
            printf("%c ", *(*(board + i) + j));
        }
        printf("\n");
    }
}
/* Drop player's disc */
int dropDisc(char (*board)[COLS], int col, char symbol) {
    for (int i = ROWS - 1; i >= 0; i--) {
        if (*(*(board + i) + col) == '.') {
            *(*(board + i) + col) = symbol;
            return i;
        }
    }
    return -1;
}
/* Check winning conditions */
int checkWin(char (*board)[COLS], char symbol) {
    for (int i = 0; i < ROWS; i++) {
        for (int j = 0; j < COLS; j++) {
            /* Horizontal win */
            if (j + 3 < COLS && *(*(board + i) + j) == symbol &&
                *(*(board + i) + j + 1) == symbol && *(*(board + i) + j + 2) == symbol &&
                *(*(board + i) + j + 3) == symbol)
                return 1;
            /* Vertical win */
            if (i + 3 < ROWS && *(*(board + i) + j) == symbol &&
                *(*(board + i + 1) + j) == symbol && *(*(board + i + 2) + j) == symbol &&
                *(*(board + i + 3) + j) == symbol)
                return 1;
            /* Diagonal win */
            if (i + 3 < ROWS && j + 3 < COLS && *(*(board + i) + j) == symbol &&
                *(*(board + i + 1) + j + 1) == symbol && *(*(board + i + 2) + j + 2) == symbol &&
                *(*(board + i + 3) + j + 3) == symbol)
                return 1;
            /* Reverse diagonal win */
            if (i + 3 < ROWS && j - 3 >= 0 && *(*(board + i) + j) == symbol &&
                *(*(board + i + 1) + j - 1) == symbol && *(*(board + i + 2) + j - 2) == symbol &&
                *(*(board + i + 3) + j - 3) == symbol)
                return 1;
        }
    }
    return 0;
}
int main() {
    char board[ROWS][COLS];
    int col, row;
    char player = 'X';
    initializeBoard(board);
    while (1) {
        displayBoard(board);
        printf("Player %c, choose column (0-6): ", player);
        scanf("%d", &col);
        if (col < 0 || col >= COLS) {
            printf("Invalid column!\n");
            continue;
        }
        row = dropDisc(board, col, player);
        if (row == -1) {
            printf("Column full!\n");
            continue;
        }
        if (checkWin(board, player)) {
            displayBoard(board);
            printf("Player %c wins!\n", player);
            break;
        }
        player = (player == 'X') ? 'O' : 'X';
    }
    return 0;
}
