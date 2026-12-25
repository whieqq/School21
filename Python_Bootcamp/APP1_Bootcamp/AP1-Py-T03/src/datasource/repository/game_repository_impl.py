from uuid import UUID

from domain.model.game import Game
from datasource.mapper.game_mapper import GameMapper
from datasource.repository.game_repository import GameRepository
from datasource.storage.game_storage import GameStorage


class GameRepositoryImpl(GameRepository):
    def __init__(self, storage: GameStorage):
        self._storage = storage

    def save(self, game: Game) -> None:
        record = GameMapper.to_record(game)
        self._storage.save(record)

    def get(self, game_id: UUID) -> Game | None:
        record = self._storage.get(game_id)
        if record is None:
            return None
        return GameMapper.to_domain(record)
