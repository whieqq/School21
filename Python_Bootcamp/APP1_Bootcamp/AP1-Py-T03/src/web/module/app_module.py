from flask import Flask

from web.route.game_route import GameRoute


def create_app(game_route: GameRoute) -> Flask:
    app = Flask(__name__)
    app.register_blueprint(game_route.blueprint)
    app.json.ensure_ascii = False
    return app
