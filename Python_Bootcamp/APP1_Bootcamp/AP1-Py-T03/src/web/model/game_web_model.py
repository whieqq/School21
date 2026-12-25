from uuid import UUID

from web.model.board_web_model import BoardWebModel


class GameWebModel:
    def __init__(self, game_id: UUID, board: BoardWebModel):
        self.game_id = game_id
        self.board = board
