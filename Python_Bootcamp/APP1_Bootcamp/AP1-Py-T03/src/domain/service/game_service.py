from abc import ABC, abstractmethod
from domain.model.board import Board
from domain.model.game import Game
from uuid import UUID


class GameService(ABC):
    @abstractmethod
    def get_next_move(self, game: Game) -> Board:
        """Возвращает поле с ходом компьютера"""
        ...

    @abstractmethod
    def validate_board(self, game: Game, new_board: Board) -> bool:
        """Проверяет, что предыдущие ходы не изменены"""
        ...

    @abstractmethod
    def is_game_over(self, board: Board) -> bool:
        """Проверяет закончилась ли игра"""
        ...

    @abstractmethod
    def get_game(self, game_id: UUID) -> Game | None:
        """Достаёт игру по id."""
        ...

    @abstractmethod
    def save_game(self, game: Game) -> None:
        """Сохраняет игру."""
        ...
