from prettytable import PrettyTable

from state import State

STUDENT_HEADERS = ("Студент", "Статус")
EXAMINER_HEADERS = (
    "Экзаменатор",
    "Текущий студент",
    "Всего студентов",
    "Завалил",
    "Время работы",
)
EXAMINER_HEADERS_FINAL = ("Экзаменатор", "Всего студентов", "Завалил", "Время работы")

NOBODY = "-"


def draw(frame: str) -> None:
    """Очищает терминал и выводит фрейм.

    :param frame: строка для вывода
    """
    print("\033[H\033[J", end="")
    print(frame)


def frame(state: State, elapsed: float) -> str:
    """Формирует строку текущего состояния экзамена.

    Содержит таблицы студентов и экзаменаторов,
    количество студентов в очереди и прошедшее время.

    :param state: текущее состояние
    :param elapsed: время, прошедшее с начала экзамена
    :return: строка для вывода на экран
    """
    student_table = _table(STUDENT_HEADERS, state.student_rows())
    examiner_rows = [
        _format_examiner_row(row, elapsed) for row in state.examiner_rows()
    ]
    examiner_table = _table(EXAMINER_HEADERS, examiner_rows)

    return "\n".join(
        [
            str(student_table),
            "",
            str(examiner_table),
            "",
            f"Осталось в очереди: {state.in_queue} из {state.total_students}",
            f"Время с момента начала экзамена: {_format_seconds(elapsed)}",
        ]
    )


def final_frame(state: State, elapsed: float) -> str:
    """Формирует строку финального состояния экзамена.

    Содержит итоговые таблицы, имена лучших студентов и экзаменаторов,
    имена студентов на отличление, лучшие вопросы и общий вывод.

    :param state: итоговое состояние
    :param elapsed: общее время экзамена
    :return: строка для вывода на экран
    """
    student_table = _table(STUDENT_HEADERS, state.student_rows(final=True))
    examiner_rows = [
        _format_final_examiner_row(row) for row in state.examiner_rows(final=True)
    ]
    examiner_table = _table(EXAMINER_HEADERS_FINAL, examiner_rows)

    return "\n".join(
        [
            str(student_table),
            "",
            str(examiner_table),
            "",
            f"Время с момента начала экзамена и до момента и его завершения: {_format_seconds(elapsed)}",
            f"Имена лучших студентов: {_names(state.best_students())}",
            f"Имена лучших экзаменаторов: {_names(state.best_examiners())}",
            f"Имена студентов, которых после экзамена отчислят: {_names(state.expelled_students())}",
            f"Лучшие вопросы: {_names(state.best_questions())}",
            f"Вывод: {
                'Экзамен удался' if state.is_exam_successful() else 'Экзамен не удался'
            }",
        ]
    )


def _table(headers: tuple[str, ...], rows: list[tuple]) -> PrettyTable:
    """Создает PrettyTable с заданными заголовками и строками.

    :param headers: кортеж заголовков столбцов
    :param rows: список строк таблицы
    :return: настроенный объект PrettyTable
    """
    table = PrettyTable()
    table.field_names = list(headers)
    for row in rows:
        table.add_row([str(value) for value in row])
    table.align = "c"
    table.align["Студент"] = "l"
    table.align["Экзаменатор"] = "l"
    table.align["Текущий студент"] = "l"
    return table


def _format_examiner_row(row: tuple, elapsed: float) -> tuple:
    """Форматирует строку экзаменатора для текущего состояния.

    Если экзаменатор еще не закончил, подставляет текущее прошедшее время
    вместо времени работы.

    :param row: кортеж (имя, текущий_студент, всего, завалил, work_time, finished)
    :param elapsed: время, прошедшее с начала экзамена
    :return: отформатированный кортеж
    """
    *rest, work_time, finished = row
    work_time = work_time if finished else elapsed
    return (*rest, f"{work_time:.2f}")


def _format_final_examiner_row(row: tuple) -> tuple:
    """Форматирует строку экзаменатора для финального состояния.

    :param row: кортеж (имя, всего, завалил, work_time)
    :return: отформатированный кортеж
    """
    *rest, work_time = row
    return (*rest, f"{work_time:.2f}")


def _format_seconds(value: float) -> str:
    """Форматирует секунды в строку с двумя знаками после запятой.

    :param value: количество секунд
    :return: отформатированная строка
    """
    return f"{value:.2f}"


def _names(names: list[str]) -> str:
    """Форматирует список имен в строку через запятую.

    :param names: список имен
    :return: строка с именами или NOBODY, если список пуст
    """
    return ", ".join(names) if names else NOBODY
