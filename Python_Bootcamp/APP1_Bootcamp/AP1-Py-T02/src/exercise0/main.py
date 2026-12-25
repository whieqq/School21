import loader
import render
import state
import worker
from errors import FileEmptyError, NotEnoughQuestionsError
from models import EventType
from pathlib import Path
from multiprocessing import Process, Queue
from queue import Empty

import time

REDRAW_TIMEOUT = 0.01


def main():
    path = Path(__file__).parent

    f_examiners = path / "examiners.txt"
    f_students = path / "students.txt"
    f_questions = path / "questions.txt"

    try:
        examiners = loader.load_examiners(f_examiners)
        students = loader.load_students(f_students)
        questions = loader.load_questions(f_questions)
    except (ValueError, FileEmptyError, NotEnoughQuestionsError) as e:
        print(e)
        return

    students_q = Queue()
    events_q = Queue()

    for student in students:
        students_q.put(student)
    for _ in examiners:
        students_q.put(None)

    exam_state = state.State(students, examiners, questions)
    exam_start = time.monotonic()

    procs = [
        Process(
            target=worker.examiner_worker,
            args=(examiner, students_q, events_q, questions, exam_start),
        )
        for examiner in examiners
    ]
    for p in procs:
        p.start()

    alive = len(procs)
    while alive:
        try:
            ev = events_q.get(timeout=REDRAW_TIMEOUT)
        except Empty:
            render.draw(render.frame(exam_state, time.monotonic() - exam_start))
            continue

        if ev["t"] is EventType.DONE:
            alive -= 1
        exam_state.apply(ev)
        render.draw(render.frame(exam_state, time.monotonic() - exam_start))

    for p in procs:
        p.join()

    total_time = max(st.work_time for st in exam_state.examiner_states)
    render.draw(render.final_frame(exam_state, total_time))


if __name__ == "__main__":
    main()
