def is_palindrome(number: int) -> bool:
    """Функция вычисляет является ли число палиндромом"""

    if number < 0:
        return False

    origin = number
    palindrome = 0

    while number > 0:
        palindrome = palindrome * 10 + number % 10
        number //= 10

    if origin == palindrome:
        return True

    return False


def main():
    num = int(input())
    print(is_palindrome(num))


if __name__ == "__main__":
    main()
