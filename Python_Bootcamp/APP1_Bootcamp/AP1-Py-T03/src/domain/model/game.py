from uuid import UUID
from domain.model.board import Board


class Game:
    def __init__(self, game_id: UUID, board: Board):
        self.game_id = game_id
        self.board = board
