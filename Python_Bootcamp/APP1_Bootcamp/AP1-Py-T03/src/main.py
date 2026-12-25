from di.container import Container
from web.module.app_module import create_app
from web.route.game_route import GameRoute


def main() -> None:
    container = Container()
    game_route = GameRoute(container.service)
    app = create_app(game_route)
    app.run(port=8080)


if __name__ == "__main__":
    main()
