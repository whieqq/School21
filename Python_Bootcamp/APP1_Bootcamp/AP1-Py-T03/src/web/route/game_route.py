from uuid import UUID, uuid4


from flask import Blueprint, jsonify, request

from domain.model.board import Board
from domain.model.game import Game
from domain.service.game_service import GameService
from web.mapper.game_mapper import GameWebMapper
from web.model.board_web_model import BoardWebModel
from web.model.game_web_model import GameWebModel


class GameRoute:
    def __init__(self, service: GameService):
        self._service = service
        self.blueprint = Blueprint("game", __name__)
        self._register()

    def _register(self) -> None:

        @self.blueprint.route("/game/<game_id>", methods=["POST"])
        def make_move(game_id: str):
            try:
                game_id = UUID(game_id)
            except ValueError:
                return self._respond(400, message="Некорректный UUID игры")

            data = request.get_json(silent=True)

            if not isinstance(data, dict):
                return self._respond(
                    400,
                    game_id=game_id,
                    message="Тело запроса должно быть JSON-объектом",
                )

            if "board" not in data:
                return self._respond(400, game_id=game_id, message="Нет поля board")

            # проверка: поле должно быть списком списков
            board = data["board"]
            if not isinstance(board, list) or any(
                not isinstance(row, list) for row in board
            ):
                return self._respond(
                    400,
                    game_id=game_id,
                    message="Поле board должно быть списком списков",
                )

            incoming = GameWebModel(
                game_id=game_id,
                board=BoardWebModel(cells=board),
            )
            game = GameWebMapper.to_domain(incoming)

            saved = self._service.get_game(game_id)
            if saved is None:
                return self._respond(404, game_id=game_id, message="Игра не найдена")

            if self._service.is_game_over(saved.board):
                return self._respond(
                    400,
                    game_id=game_id,
                    board=saved.board.cells,
                    game_over=True,
                    message="Игра окончена",
                )

            if not self._service.validate_board(saved, game.board):
                return self._respond(
                    400,
                    game_id=game_id,
                    board=saved.board.cells,
                    game_over=False,
                    message="Некорректное поле",
                )

            game_over = self._service.is_game_over(game.board)
            updated = game

            if not game_over:
                new_board = self._service.get_next_move(game)
                updated = Game(game_id=game_id, board=new_board)
                game_over = self._service.is_game_over(updated.board)

            self._service.save_game(updated)

            model = GameWebMapper.to_web(updated)
            return self._respond(
                200,
                game_id=model.game_id,
                board=model.board.cells,
                game_over=game_over,
                message="Игра окончена" if game_over else ":Жду твоего хода",
            )

        @self.blueprint.route("/game", methods=["GET"])
        def create_game():
            game_id = uuid4()
            empty_board = [[Board.EMPTY] * Board.SIZE for _ in range(Board.SIZE)]
            game = Game(game_id=game_id, board=Board(cells=empty_board))
            self._service.save_game(game)

            model = GameWebMapper.to_web(game)
            return self._respond(
                201,
                game_id=model.game_id,
                board=model.board.cells,
                game_over=False,
                message="Игра создана",
            )

        @self.blueprint.route("/game/<game_id>", methods=["GET"])
        def get_game(game_id: str):
            try:
                game_id = UUID(game_id)
            except ValueError:
                return self._respond(400, message="Некорректный UUID игры")

            game = self._service.get_game(game_id)
            if game is None:
                return self._respond(404, game_id=game_id, message="Игра не найдена")

            model = GameWebMapper.to_web(game)
            return self._respond(
                200,
                game_id=model.game_id,
                board=model.board.cells,
                game_over=self._service.is_game_over(game.board),
            )

    @staticmethod
    def _respond(status, *, game_id=None, board=None, game_over=None, message=None):
        return jsonify(
            {
                "game_id": str(game_id) if game_id is not None else None,
                "board": board,
                "game_over": game_over,
                "message": message,
            }
        ), status
