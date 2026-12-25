def min_cost_pair_same_year(table: list[list], work_time: int) -> int:
    data = {}

    for year, cost, work in table:
        data.setdefault(year, []).append((cost, work))

    min_cost = None
    for year, items in data.items():
        for i in range(len(items)):
            for j in range(i + 1, len(items)):
                cost1, work1 = items[i]
                cost2, work2 = items[j]

                if work1 + work2 == work_time:
                    total = cost1 + cost2
                    if min_cost is None or total < min_cost:
                        min_cost = total

    return min_cost


def main():

    n = input().split()

    try:
        device_count = int(n[0])
        total_work_time = int(n[1])

        if device_count < 1 or total_work_time < 1:
            raise ValueError
    except ValueError:
        print("Incorrected input")
        return

    table = []
    for _ in range(device_count):
        table.append(input().split())

    try:
        table = [[int(x) for x in row] for row in table]
    except ValueError:
        print("Incorrected input")
        return

    total = min_cost_pair_same_year(table, total_work_time)

    if total:
        print(total)


if __name__ == "__main__":
    main()
