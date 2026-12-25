from uuid import UUID

from datasource.model.game_record import GameRecord
from datasource.storage.thread_safe_game_map import ThreadSafeGameMap


class GameStorage:
    _instance = None

    def __new__(cls):
        if cls._instance is None:
            cls._instance = super().__new__(cls)
            cls._instance._games = ThreadSafeGameMap()
        return cls._instance

    def save(self, game: GameRecord) -> None:
        self._games.set(game.game_id, game)

    def get(self, game_id: UUID) -> GameRecord | None:
        return self._games.get(game_id)
