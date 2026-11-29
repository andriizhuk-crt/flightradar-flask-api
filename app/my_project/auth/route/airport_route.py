from flask import Blueprint
from app.my_project.auth.controller.airport_controller import AirportController

airport_bp = Blueprint("airports", __name__, url_prefix="/api/airports")
controller = AirportController()

airport_bp.add_url_rule("", view_func=controller.get_all, methods=["GET"])
airport_bp.add_url_rule("/<int:airport_id>", view_func=controller.get_by_id, methods=["GET"])
airport_bp.add_url_rule("/country/<int:country_id>", view_func=controller.get_by_country_id, methods=["GET"])
airport_bp.add_url_rule("", view_func=controller.create, methods=["POST"])
airport_bp.add_url_rule("/<int:airport_id>", view_func=controller.update, methods=["PUT"])
airport_bp.add_url_rule("/<int:airport_id>", view_func=controller.delete, methods=["DELETE"])