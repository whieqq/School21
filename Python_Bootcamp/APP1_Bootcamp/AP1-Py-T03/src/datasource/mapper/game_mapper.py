from domain.model.board import Board
from domain.model.game import Game
from datasource.model.board_record import BoardRecord
from datasource.model.game_record import GameRecord


class GameMapper:
    @staticmethod
    def to_record(game: Game) -> GameRecord:
        board_record = BoardRecord(cells=[row[:] for row in game.board.cells])
        return GameRecord(game_id=game.game_id, board=board_record)

    @staticmethod
    def to_domain(record: GameRecord) -> Game:
        board = Board(cells=[row[:] for row in record.board.cells])
        return Game(game_id=record.game_id, board=board)
