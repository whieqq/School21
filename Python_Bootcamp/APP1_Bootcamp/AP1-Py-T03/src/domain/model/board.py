class Board:
    EMPTY = 0
    SIZE = 3
    PLAYER_1 = 1
    PLAYER_2 = 2

    def __init__(self, cells: list[list[int]]):
        self.cells = cells

    def set_cell(self, row: int, col: int, value: int) -> None:
        self.cells[row][col] = value

    def copy(self) -> "Board":
        return Board([row[:] for row in self.cells])
