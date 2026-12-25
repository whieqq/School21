from pathlib import Path


def create_matrix() -> list[list]:

    matrix = []

    path = Path(__file__).parent / "input.txt"

    with open(path, "r") as f:
        for line in f:
            row = list(map(int, line.split()))
            matrix.append(row)

    return matrix


def is_square(m: list[list], row: int, col: int, lr: int, lc: int) -> bool:

    tl = (row, col)  # tl
    tr = (row, col)  # tr
    bl = (row, col)  # bl
    br = (row, col)  # br

    ac = [row, col]  # anchor_coord
    cc = [row, col]  # cursor_coord

    cells_to_clear = set()

    # go bottom
    while ac[0] < lr and m[ac[0]][ac[1]]:
        # go left
        while cc[1] >= 0 and m[cc[0]][cc[1]]:
            cells_to_clear.add(tuple(cc))
            if tl[1] >= cc[1] and tl[0] >= cc[0]:
                tl = cc[:]
            if bl[1] >= cc[1] and bl[0] <= cc[0]:
                bl = cc[:]
            cc[1] -= 1

        cc = ac[:]
        cc[1] += 1

        # go right
        while cc[1] < lc and m[cc[0]][cc[1]]:
            cells_to_clear.add(tuple(cc))
            if tr[1] <= cc[1] and tr[0] >= cc[0]:
                tr = cc[:]
            if br[1] <= cc[1] and br[0] <= cc[0]:
                br = cc[:]
            cc[1] += 1

        ac[0] += 1
        cc = ac[:]

    # zero out the shape
    for rc in cells_to_clear:
        m[rc[0]][rc[1]] = 0

    height = bl[0] - tl[0] + 1
    width = tr[1] - tl[1] + 1
    return height == width and len(cells_to_clear) == height * width


def main():

    matrix = create_matrix()
    square = 0
    circle = 0

    len_row = len(matrix)
    len_col = len(matrix[0])

    for row in range(len_row):
        for col in range(len_col):
            if matrix[row][col] == 1:
                if is_square(matrix, row, col, len_row, len_col):
                    square += 1
                else:
                    circle += 1

    print(square, circle)


if __name__ == "__main__":
    main()
