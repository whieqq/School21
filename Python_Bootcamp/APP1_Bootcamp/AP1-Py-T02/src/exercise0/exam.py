from models import Sex, Student, Examiner, Mood, Question, ExamResult
from loader import QUANTITY_OF_QUESTIONS
import random


def response(question: list[str], sex: Sex) -> str:
    """
    Выбирает случайное слово из вопроса по закону золотого сечения.

    :param question: вопрос в виде списка слов
    :param sex: пол студента (влияет на порядок слов)
    :return: выбранное слово
    """

    phi = (1 + 5**0.5) / 2
    remainder = 1
    weights = []

    if sex is Sex.WOMAN:
        question = question[::-1]

    for _ in range(len(question) - 1):
        w = remainder / phi
        weights.append(w)
        remainder -= w
    weights.append(remainder)

    return random.choices(question, weights=weights)[0]


def random_answer(question: list, sex: Sex, answers: list[str]) -> None:
    """
    Выбирает случайное слово и переносит его из вопроса в ответы.

    :param question: вопрос в виде списка слов (изменяется на месте)
    :param sex: пол, влияет на порядок слов при выборе
    :param answers: список, куда добавляется выбранное слово
    """
    ans = response(question, sex)
    answers.append(ans)
    if sex is Sex.WOMAN:
        indx = len(question) - 1 - question[::-1].index(ans)
        del question[indx]
    else:
        question.remove(ans)


def examiner_responses(question: list, sex: Sex) -> list[str]:
    """Возвращает список правильных ответов на вопрос экзаменатора.

    :param question: вопрос в виде списка слов
    :param sex: пол экзаменатора, влияет на порядок слов
    :return список слов - правильные ответы
    """

    q = question.copy()

    answers = []
    random_answer(q, sex, answers)

    while q and (random.random() < 1 / 3):
        random_answer(q, sex, answers)

    return answers


def examiner_mood() -> Mood:
    """Возвращает случайное настроение экзаменатора.

    :return: настроение из перечисления Mood
    """

    weights = [1, 2, 5]
    return random.choices(list(Mood), weights=weights)[0]


def conduct_exam(
    questions: list[Question], student: Student, examiner: Examiner
) -> ExamResult:
    """Проводит экзамен: выбирает случайные вопросы, сравнивает ответы студента
    с правильными ответами экзаменатора и возвращает результат.

    :param questions: все доступные вопросы, из которых случайно выбираются ``QUANTITY_OF_QUESTIONS`` вопросов
    :param student: студент с полями (id, name, sex)
    :param examiner: экзаменатор с полями (id, name, sex)
    :return: ExamResult с полями (passed, correct_question_ids)
    """

    questions_3 = random.sample(questions, k=QUANTITY_OF_QUESTIONS)
    correct_question_ids = []

    correct_answers_count = 0
    question_count = len(questions_3)
    for q in questions_3:
        tmp = q.text.split()
        if response(tmp, student.sex) in examiner_responses(tmp, examiner.sex):
            correct_question_ids.append(q.id)
            correct_answers_count += 1

    ids = tuple(correct_question_ids)
    mood = examiner_mood()
    match mood:
        case Mood.BAD:
            passed = False
        case Mood.GOOD:
            passed = True
        case Mood.NEUTRAL:
            passed = correct_answers_count * 2 > question_count
    return ExamResult(passed, ids)


def exam_duration(name: str) -> float:
    """Возвращает случайную длительность экзамена для экзаменатора.

    :param name: имя экзаменатора
    :return: длительность экзамена в секундах
    """

    len_name = len(name)
    return random.uniform(len_name - 1, len_name + 1)
