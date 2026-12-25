from uuid import UUID

from datasource.model.board_record import BoardRecord


class GameRecord:
    def __init__(self, game_id: UUID, board: BoardRecord):
        self.game_id = game_id
        self.board = board
