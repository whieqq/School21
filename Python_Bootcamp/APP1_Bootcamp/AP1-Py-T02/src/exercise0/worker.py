import random
import time
from multiprocessing import Queue

import exam
from models import Examiner, Question, EventType

LUNCH_AFTER = 30.0
LUNCH_RANGE = (12.0, 18.0)


def examiner_worker(
    examiner: Examiner,
    students_q: Queue,
    events_q: Queue,
    questions: list[Question],
    exam_start: float,
) -> None:
    """Основной цикл работы экзаменатора.

    Получает студентов из очереди, проводит экзамен, формирует результаты
    и отправляет события в очередь событий. После 30 секунд работы
    экзаменатор идёт на обед (12-18 секунд).

    :param examiner: экзаменатор
    :param students_q: очередь студентов
    :param events_q: очередь событий
    :param questions: список вопросов для экзамена
    :param exam_start: время начала экзамена
    """
    had_lunch = False
    work_time = 0.0

    while True:
        student = students_q.get()
        if student is None:
            break

        events_q.put(
            {
                "t": EventType.START,
                "examiner_id": examiner.id,
                "student_id": student.id,
            }
        )

        duration = exam.exam_duration(examiner.name)
        time.sleep(duration)
        work_time += duration

        result = exam.conduct_exam(questions, student, examiner)

        events_q.put(
            {
                "t": EventType.RESULT,
                "examiner_id": examiner.id,
                "student_id": student.id,
                "passed": result.passed,
                "correct_question_ids": result.correct_question_ids,
                "finished_at": time.monotonic() - exam_start,
                "work_time": work_time,
            }
        )

        if not had_lunch and time.monotonic() - exam_start > LUNCH_AFTER:
            had_lunch = True
            duration = random.uniform(*LUNCH_RANGE)
            time.sleep(duration)
            work_time += duration

    events_q.put(
        {
            "t": EventType.DONE,
            "examiner_id": examiner.id,
            "work_time": work_time,
        }
    )
