from uuid import UUID

from domain.service.game_service import GameService
from domain.model.game import Game
from domain.model.board import Board
from datasource.repository.game_repository import GameRepository


class GameServiceImpl(GameService):
    def __init__(self, repository: GameRepository):
        self._repository = repository

    def get_game(self, game_id: UUID):
        return self._repository.get(game_id)

    def save_game(self, game: Game):
        self._repository.save(game)

    def get_next_move(self, game: Game) -> Board:
        board = game.board.copy()
        _, best_move = self._minimax(board, Board.PLAYER_2)
        if best_move is not None:
            r, c = best_move
            board.set_cell(r, c, Board.PLAYER_2)
        return board

    def validate_board(self, game: Game, new_board: Board) -> bool:

        old = game.board.cells
        new = new_board.cells
        old_size = len(old)

        # проверка: размерность
        if len(new) != old_size or any(len(row) != old_size for row in new):
            return False

        # проверка: старые ходы не изменены и значения корректные
        # игрок должен сделать ровно один новый ход
        count_new = 0
        for r in range(old_size):
            for c in range(old_size):
                old_cell = old[r][c]
                new_cell = new[r][c]

                if type(new_cell) is not int or new_cell not in (
                    Board.EMPTY,
                    Board.PLAYER_1,
                    Board.PLAYER_2,
                ):
                    return False

                if old_cell != Board.EMPTY and old_cell != new_cell:
                    return False

                if old_cell == Board.EMPTY and new_cell != Board.EMPTY:
                    if new_cell != Board.PLAYER_1:
                        return False
                    count_new += 1

        return count_new == 1

    def is_game_over(self, board: Board) -> bool:
        return self._evaluate(board) is not None

    def _is_winning_line(self, line: list[int]) -> bool:

        first = line[0]
        return first != Board.EMPTY and all(cell == first for cell in line)

    def _evaluate(self, board: Board) -> int | None:
        cells = board.cells
        size = len(cells)

        # строки и столбцы
        for i in range(size):
            row = cells[i]
            col = [cells[r][i] for r in range(size)]
            for line in (row, col):
                if self._is_winning_line(line):
                    return 10 if line[0] == Board.PLAYER_2 else -10

        # диагонали
        main_diag = [cells[i][i] for i in range(size)]
        anti_diag = [cells[i][size - 1 - i] for i in range(size)]
        for line in (main_diag, anti_diag):
            if self._is_winning_line(line):
                return 10 if line[0] == Board.PLAYER_2 else -10

        # нет пустых клеток — ничья
        if all(cells[r][c] != Board.EMPTY for r in range(size) for c in range(size)):
            return 0

        return None

    def _minimax(self, board: Board, player: int) -> tuple[int, tuple[int, int] | None]:

        score = self._evaluate(board)
        if score is not None:
            return score, None

        if player == Board.PLAYER_2:
            best_score = float("-inf")
        else:
            best_score = float("inf")
        best_move = None

        for r in range(len(board.cells)):
            for c in range(len(board.cells)):
                if board.cells[r][c] == Board.EMPTY:
                    board.cells[r][c] = player
                    score, _ = self._minimax(
                        board,
                        Board.PLAYER_2 if player == Board.PLAYER_1 else Board.PLAYER_1,
                    )
                    board.cells[r][c] = Board.EMPTY

                    if player == Board.PLAYER_2 and score > best_score:
                        best_score, best_move = score, (r, c)
                    elif player == Board.PLAYER_1 and score < best_score:
                        best_score, best_move = score, (r, c)

        return best_score, best_move
