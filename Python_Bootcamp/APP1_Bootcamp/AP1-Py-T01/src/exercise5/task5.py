def str_to_float(string: str) -> float:

    count_dot = string.count(".")
    number = list(string.split("."))

    if count_dot == 0:
        int_part = number[0]
        fract_part = ""
    elif count_dot == 1:
        int_part = number[0]
        fract_part = number[1]
    else:
        raise ValueError

    sign = 1

    if int_part and int_part[0] == "-":
        sign = -1
        int_part = int_part[1:]
    elif int_part and int_part[0] == "+":
        int_part = int_part[1:]

    if (
        (not int_part and not fract_part)
        or (int_part and not int_part.isdigit())
        or (fract_part and not fract_part.isdigit())
    ):
        raise ValueError

    int_number = 0
    for ch in int_part:
        int_number = int_number * 10 + (ord(ch) - 48)

    fract_number = 0
    for ch in fract_part:
        fract_number = fract_number * 10 + (ord(ch) - 48)

    if fract_part:
        fract_number = fract_number / (10 ** len(fract_part))

    float_number = sign * (int_number + fract_number)

    return float_number


def main():

    string = input()

    try:
        num_float = str_to_float(string)
        print(f"{num_float * 2:.3f}")
    except ValueError:
        print("Incorrected input")


if __name__ == "__main__":
    main()
