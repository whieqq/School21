from domain.model.board import Board
from domain.model.game import Game
from web.model.board_web_model import BoardWebModel
from web.model.game_web_model import GameWebModel


class GameWebMapper:
    @staticmethod
    def to_web(game: Game) -> GameWebModel:
        return GameWebModel(
            game_id=game.game_id,
            board=BoardWebModel(cells=[row[:] for row in game.board.cells]),
        )

    @staticmethod
    def to_domain(model: GameWebModel) -> Game:
        return Game(
            game_id=model.game_id,
            board=Board(cells=[row[:] for row in model.board.cells]),
        )
