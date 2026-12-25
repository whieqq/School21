def main():

    numbers = input().split()

    degree = int(numbers[0])
    point = float(numbers[1])

    dap = 0  # derivative_at_point

    for d in range(degree, -1, -1):
        coef = float(input())
        if d > 0:
            dap += d * coef * point ** (d - 1)

    print(f"{dap:.3f}")


if __name__ == "__main__":
    main()
