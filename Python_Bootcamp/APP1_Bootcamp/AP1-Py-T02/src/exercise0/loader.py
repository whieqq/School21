from models import Student, Examiner, Sex, Question
from errors import NotEnoughQuestionsError, FileEmptyError

QUANTITY_OF_QUESTIONS = 3


def load_humans(file: str, model) -> list:
    """Загружает список студентов или экзаменаторов из файла.

    Формат файла: каждая строка содержит имя и пол (через пробел).
    Поля: имя (str), пол (Sex.MAN или Sex.WOMAN).

    :param file: путь к файлу
    :param model: класс Student или Examiner
    :return: список загруженных объектов
    :raises FileEmptyError: если файл пустой
    :raises ValueError: если строка имеет неверный формат
    """

    data = []

    with open(file, "r", encoding="utf-8") as f:
        for num, line in enumerate(f, 1):
            tmp = line.strip()
            if not tmp:
                continue
            try:
                name, sex = tmp.split()
                data.append(model(len(data), name, Sex(sex)))
            except ValueError as e:
                raise ValueError(f"{file}, строка {num}: {e}") from None

    if not data:
        raise FileEmptyError(f"Файл {file} пустой") from None
    return data


def load_students(file: str) -> list[Student]:
    """Загружает список студентов из файла.

    :param file: путь к файлу
    :return: список объектов Student
    """
    return load_humans(file, Student)


def load_examiners(file: str) -> list[Examiner]:
    """Загружает список экзаменаторов из файла.

    :param file: путь к файлу
    :return: список объектов Examiner
    """
    return load_humans(file, Examiner)


def load_questions(file: str) -> list[Question]:
    """Загружает список вопросов из файла.

    Формат файла: каждая строка — текст одного вопроса.
    Минимальное количество вопросов: ``QUANTITY_OF_QUESTIONS``.

    :param file: путь к файлу
    :return: список объектов Question
    :raises NotEnoughQuestionsError: если вопросов меньше ``QUANTITY_OF_QUESTIONS``
    """

    data = []

    with open(file, "r", encoding="utf-8") as f:
        for line in f:
            text = line.strip()
            if not text:
                continue
            data.append(Question(len(data), text))
    if len(data) < QUANTITY_OF_QUESTIONS:
        raise NotEnoughQuestionsError(
            f"Необходимо минимум {QUANTITY_OF_QUESTIONS} вопроса"
        ) from None

    return data
