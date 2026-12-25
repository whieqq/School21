def main():
    """Вычисление скалярного произведения двух векторов в трехмерном пространстве."""

    vector1 = list(map(float, input().split()))
    vector2 = list(map(float, input().split()))

    dot_product = 0

    for coord1, coord2 in zip(vector1, vector2):
        dot_product += coord1 * coord2

    print(dot_product)


if __name__ == "__main__":
    main()
