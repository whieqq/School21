def max_coins(field: list[list[int]], rows: int, cols: int) -> int:

    collected = [[0] * cols for _ in range(rows)]

    for row in range(rows):
        for col in range(cols):
            if row == 0 and col == 0:
                best = 0
            elif row == 0:
                best = collected[row][col - 1]
            elif col == 0:
                best = collected[row - 1][col]
            else:
                best = max(collected[row - 1][col], collected[row][col - 1])

            collected[row][col] = best + field[row][col]

    return collected[rows - 1][cols - 1]


def main():

    rows, cols = map(int, input().split())

    field = []
    for _ in range(rows):
        field.append(list(map(int, input().split())))

    print(max_coins(field, rows, cols))


if __name__ == "__main__":
    main()
