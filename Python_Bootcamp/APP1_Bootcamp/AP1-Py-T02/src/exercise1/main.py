import os
from pathlib import Path
import asyncio
import aiohttp
from aioconsole import ainput
from itertools import count
import aiofiles
from prettytable import PrettyTable

image_counter = count()

MAGIC_BYTES = {
    b"\xff\xd8\xff": "jpeg",
    b"\x89PNG\r\n\x1a\n": "png",
    b"\x42\x4d": "bmp",
    b"\x00\x00\x01\x00": "ico",
    b"\x47\x49\x46\x38": "gif",
}


def get_next_filename(extension: str) -> str:
    """
    Возвращает уникальное имя файла для изображения с указанным расширением.

    Имя формируется как 'img_{N}.{extension}', где N — инкрементируемый счётчик.

    :param extension: Расширение файла (например, 'jpeg', 'png').
    :return: str — сгенерированное имя файла.
    """
    idx = next(image_counter)
    return f"img_{idx}.{extension}"


def get_valid_save_path() -> Path:
    """
    Запрашивает у пользователя путь к каталогу и валидирует его.

    Проверяет существование каталога, что это именно директория,
    и наличие прав на запись.

    Повторно запрашивает ввод при некорректных данных.

    :return: Path — валидный путь к каталогу с правами на запись.
    """
    while True:
        path_str = input("Введи путь до каталога для сохранения изображений: ").strip()
        p = Path(path_str)
        if not p.exists():
            print("Такого каталога не существует")
            continue
        if not p.is_dir():
            print("Необходимо ввести путь к каталогу")
            continue
        if not os.access(p, os.W_OK | os.X_OK):
            print("Нет прав записи в данный каталог")
            continue
        return p


async def process(
    url: str, session: aiohttp.ClientSession, save_dir: Path, result: list[tuple]
):
    """
    Асинхронная функция, которая представляет собой задачу обработки.

    Проверяет, что url ведет на изображение и скачивает его.

    При успехе или ошибке добавляет в result кортеж (url, статус).

    :param url: URL на картинку
    :param session: Сессия
    :param save_dir: Путь в директорию в которую будет скачано изображение
    :param result: Список кортежей (url, статус).
    """

    try:
        async with session.get(url, timeout=aiohttp.ClientTimeout(total=15)) as resp:
            if resp.status != 200:
                result.append((url, "Ошибка"))
                return

            first_bytes = await resp.content.read(8)

            detected_format = None
            for magic, fmt in MAGIC_BYTES.items():
                if first_bytes.startswith(magic):
                    detected_format = fmt
                    break

            if detected_format is None:
                result.append((url, "Ошибка"))
                return

            file_name = save_dir / get_next_filename(detected_format)

            async with aiofiles.open(file_name, "wb") as f:
                await f.write(first_bytes)
                async for chunk in resp.content:
                    await f.write(chunk)

        result.append((url, "Успех"))
    except Exception:
        result.append((url, "Ошибка"))


async def worker(
    session: aiohttp.ClientSession,
    queue: asyncio.Queue,
    save_dir: Path,
    result: list[tuple],
):
    """
    Асинхронный рабочий процесс, который бесконечно извлекает элементы из очереди
    и отправляет их на обработку функции process.

    :param queue: Очередь элементов для обработки.
    :param save_dir: Путь в директорию, в которую будет скачано изображение
    :param result: Список кортежей (url, статус)
    """

    while True:
        url = await queue.get()
        try:
            await process(url, session, save_dir, result)
        finally:
            queue.task_done()


async def iostream(queue: asyncio.Queue, submitted: list):
    """
    Асинхронный процесс, который ждет ввода с консоли до тех пор, пока не будет введена пустая строка.

    Введенные строки добавляются в очередь для последующей обработки и добавляет строку в список задач.

    :param queue: Очередь элементов для обработки.
    :param submitted: Список задач.
    :return: None
    """

    while True:
        url = await ainput("Введите URL: ")
        url = url.strip()
        if not url:
            break
        submitted.append(url)
        await queue.put(url)


async def manager(
    queue: asyncio.Queue,
    iostream_task: asyncio.Task,
    worker_tasks: list[asyncio.Task],
    submitted: list,
    result: list[tuple],
):
    """
    Менеджер координирует работу между вводом/выводом и рабочими процессами.

    Дожидается окончания ввода/вывода и обработки накопившейся очереди и завершает рабочие процессы.

    :param queue: Очередь элементов для обработки.
    :param iostream_task: Процесс ввода/вывода.
    :param worker_tasks: Рабочие процессы.
    :param submitted: Список задач.
    :param result: Список кортежей (url, статус)
    """

    await iostream_task

    if len(result) < len(submitted):
        print("Ожидаем завершения всех загрузок...")

    await queue.join()

    for task in worker_tasks:
        task.cancel()
    await asyncio.gather(*worker_tasks, return_exceptions=True)


def render(result: list[tuple]):
    """
    Формирует строку итога и выводит таблицу по результатам.

    :param result: Список кортежей (url, статус)
    :return: None
    """
    table = PrettyTable()
    table.field_names = ["Ссылка", "Статус"]
    table.align = "l"
    table.add_rows(result)

    print(table)


async def main():
    """
    Основная функция, которая создает асинхронные задачи для ввода/вывода, рабочих процессов и менеджера и дожидается завершения менеджера.
    """

    save_dir = get_valid_save_path()
    submitted = []
    results = []

    # Создание очереди элементов для обработки
    queue = asyncio.Queue()

    async with aiohttp.ClientSession() as session:
        # Создание задач
        worker_tasks = [
            asyncio.create_task(worker(session, queue, save_dir, results))
            for _ in range(5)
        ]
        iostream_task = asyncio.create_task(iostream(queue, submitted))
        manager_task = asyncio.create_task(
            manager(queue, iostream_task, worker_tasks, submitted, results)
        )

        await manager_task
    render(results)


if __name__ == "__main__":
    asyncio.run(main())
