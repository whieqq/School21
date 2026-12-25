from datasource.repository.game_repository_impl import GameRepositoryImpl
from datasource.storage.game_storage import GameStorage
from domain.service.game_service_impl import GameServiceImpl


class Container:
    def __init__(self):
        self.storage = GameStorage()
        self.repository = GameRepositoryImpl(self.storage)
        self.service = GameServiceImpl(self.repository)
