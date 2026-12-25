from dataclasses import dataclass
from fractions import Fraction

from models import Student, Examiner, Question, Status, EventType
from errors import UnknownEventError


@dataclass
class StudentState:
    """Состояние одного студента."""

    status: Status = Status.QUEUE
    finished_at: float = 0.0


@dataclass
class ExaminerState:
    """Состояние одного экзаменатора."""

    current_student_id: int | None = None
    total: int = 0
    failed: int = 0
    work_time: float = 0.0
    finished: bool = False

    @property
    def fail_rate(self) -> Fraction:
        """Возвращает процент провалённых экзаменов.

        :return: доля провалённых экзаменов из общего числа
        """

        return Fraction(self.failed, self.total)


class State:
    """Хранит и обновляет состояние всего экзамена.

    Обрабатывает события от экзаменаторов и предоставляетданные для рендеринга.
    """

    def __init__(
        self,
        students: list[Student],
        examiners: list[Examiner],
        questions: list[Question],
    ) -> None:
        """Инициализирует состояние.

        :param students: список студентов
        :param examiners: список экзаменаторов
        :param questions: список вопросов
        """

        self.students = students
        self.examiners = examiners
        self.questions = questions

        self.student_states = [StudentState() for _ in students]
        self.examiner_states = [ExaminerState() for _ in examiners]
        self.correct_counts = [0] * len(questions)

    def apply(self, ev: dict) -> None:
        """Обрабатывает одно событие.

        :param ev: словарь с типом события и данными
        :raises UnknownEventError: если тип события неизвестен
        """

        match ev["t"]:
            case EventType.START:
                self.examiner_states[ev["examiner_id"]].current_student_id = ev[
                    "student_id"
                ]
            case EventType.RESULT:
                self._apply_result(ev)
            case EventType.DONE:
                examiner = self.examiner_states[ev["examiner_id"]]
                examiner.finished = True
                examiner.current_student_id = None
                examiner.work_time = ev["work_time"]
            case _:
                raise UnknownEventError(f"Неизвестное событие: {ev!r}")

    def _apply_result(self, ev: dict) -> None:
        """Обрабатывает событие с результатом экзамена.

        Обновляет статус студента, статистику экзаменатора и счётчики правильных ответов на вопросы.

        :param ev: словарь с данными результата

        """
        student = self.student_states[ev["student_id"]]
        student.status = Status.PASSED if ev["passed"] else Status.FAILED
        student.finished_at = ev["finished_at"]

        examiner = self.examiner_states[ev["examiner_id"]]
        examiner.total += 1
        if not ev["passed"]:
            examiner.failed += 1
        examiner.work_time = ev["work_time"]
        examiner.current_student_id = None

        for question_id in ev["correct_question_ids"]:
            self.correct_counts[question_id] += 1

    @property
    def total_students(self) -> int:
        """Возвращает общее количество студентов."""

        return len(self.students)

    @property
    def in_queue(self) -> int:
        """Возвращает количество студентов в очереди."""

        return sum(1 for s in self.student_states if s.status is Status.QUEUE)

    def student_rows(self, final: bool = False) -> list[tuple[str, str]]:
        """Возвращает строки для таблицы студентов.

        :param final: если True, исключает студентов из очереди
        :return: список кортежей (имя, статус)
        """

        order = {Status.QUEUE: 0, Status.PASSED: 1, Status.FAILED: 2}
        ids = range(self.total_students)
        if final:
            ids = [i for i in ids if self.student_states[i].status is not Status.QUEUE]
        ids = sorted(
            ids,
            key=lambda i: (
                order[self.student_states[i].status],
                self.student_states[i].finished_at,
            ),
        )
        return [
            (self.students[i].name, self.student_states[i].status.value) for i in ids
        ]

    def examiner_rows(self, final: bool = False) -> list[tuple]:
        """Возвращает строки для таблицы экзаменаторов.

        :param final: если True, возвращает итоговые данные без текущего студента
        :return: список кортежей с данными экзаменаторов
        """

        rows = []
        for examiner, st in zip(self.examiners, self.examiner_states):
            if final:
                rows.append((examiner.name, st.total, st.failed, st.work_time))
                continue
            current = (
                "-"
                if st.current_student_id is None
                else self.students[st.current_student_id].name
            )
            rows.append(
                (examiner.name, current, st.total, st.failed, st.work_time, st.finished)
            )
        return rows

    def best_students(self) -> list[str]:
        """Возвращает имена лучших студентов.

        Лучшие — те, кто первым сдал экзамен.

        :return: список имён лучших студентов
        """

        ids = self._ids_with(Status.PASSED)
        best = _all_min(ids, lambda i: self.student_states[i].finished_at)
        return [self.students[i].name for i in best]

    def expelled_students(self) -> list[str]:
        """Возвращает имена студентов, которых отчислят.

        Худшие - те, кто первым провалил экзамен

        :return: список имён отчисленных студентов
        """

        ids = self._ids_with(Status.FAILED)
        best = _all_min(ids, lambda i: self.student_states[i].finished_at)
        return [self.students[i].name for i in best]

    def best_examiners(self) -> list[str]:
        """Возвращает имена лучших экзаменаторов.

        Лучшие — те, у кого минимальный процент провалённых экзаменов.

        :return: список имён лучших экзаменаторов
        """

        ids = [i for i, st in enumerate(self.examiner_states) if st.total > 0]
        best = _all_min(ids, lambda i: self.examiner_states[i].fail_rate)
        return [self.examiners[i].name for i in best]

    def best_questions(self) -> list[str]:
        """Возвращает лучшие вопросы.

        Лучшие — те, на которые больше всего студентов ответили правильно.

        :return: список текстов лучших вопросов
        """

        if not any(self.correct_counts):
            return []
        best = _all_max(range(len(self.questions)), lambda i: self.correct_counts[i])
        return [self.questions[i].text for i in best]

    def is_exam_successful(self) -> bool:
        """Проверяет, удался ли экзамен.

        Экзамен считается удавшимся, если более 85% студентов его сдали.

        :return: True если экзамен удался
        """

        passed = len(self._ids_with(Status.PASSED))
        return passed > 0.85 * self.total_students

    def _ids_with(self, status: Status) -> list[int]:
        """
        Возвращает индексы студентов с заданным статусом.

        :param status: статус для поиска
        :return: список индексов
        """

        return [i for i, st in enumerate(self.student_states) if st.status is status]


def _all_min(items, key):
    """
    Возвращает элементы с минимальным значением ключа.

    :param items: список элементов
    :param key: функция-ключ для сравнения
    :return: список элементов с минимальным значением
    """

    if not items:
        return []
    best = min(key(i) for i in items)
    return [i for i in items if key(i) == best]


def _all_max(items, key):
    """
    Возвращает элементы с максимальным значением ключа.

    :param items: список элементов
    :param key: функция-ключ для сравнения
    :return: список элементов с максимальным значением
    """

    if not items:
        return []
    best = max(key(i) for i in items)
    return [i for i in items if key(i) == best]
