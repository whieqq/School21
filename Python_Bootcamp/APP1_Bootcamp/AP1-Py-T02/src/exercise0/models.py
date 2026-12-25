from typing import NamedTuple
from enum import Enum


class Sex(Enum):
    """Пол студента или экзаменатора."""

    WOMAN = "Ж"
    MAN = "М"


class Student(NamedTuple):
    """Студент, проходящий экзамен."""

    id: int
    name: str
    sex: Sex


class Examiner(NamedTuple):
    """Экзаменатор, проводящий экзамен."""

    id: int
    name: str
    sex: Sex


class Question(NamedTuple):
    """Вопрос на экзамене."""

    id: int
    text: str


class Mood(Enum):
    """Настроение экзаменатора."""

    BAD = "Плохое"
    GOOD = "Хорошее"
    NEUTRAL = "Нейтральное"


class ExamResult(NamedTuple):
    """Результат прохождения экзамена."""

    passed: bool
    correct_question_ids: tuple[int, ...]


class Status(Enum):
    """Статус студента в очереди."""

    QUEUE = "Очередь"
    PASSED = "Сдал"
    FAILED = "Провалил"


class EventType(Enum):
    """Тип события"""

    START = "Начало экзамена"
    RESULT = "Результат"
    DONE = "Экзаменатор закончил прием"
