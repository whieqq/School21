import threading
from uuid import UUID

from datasource.model.game_record import GameRecord


class ThreadSafeGameMap:
    def __init__(self):
        self._data: dict[UUID, GameRecord] = {}
        self._lock = threading.Lock()

    def set(self, key: UUID, value: GameRecord) -> None:
        with self._lock:
            self._data[key] = value

    def get(self, key: UUID) -> GameRecord | None:
        with self._lock:
            return self._data.get(key)
