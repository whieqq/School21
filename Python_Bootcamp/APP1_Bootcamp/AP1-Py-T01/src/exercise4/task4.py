def print_pascal_triangle(n: int) -> None:

    row = [1]
    for _ in range(n):
        print(" ".join(map(str, row)))
        row = [1] + [row[j] + row[j + 1] for j in range(len(row) - 1)] + [1]


def main():

    try:
        number = int(input())
    except ValueError:
        print("Natural number was expected")
        return

    if number <= 0:
        print("Natural number was expected")
        return

    print_pascal_triangle(number)


if __name__ == "__main__":
    main()
