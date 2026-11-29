from flask import Blueprint
from app.my_project.auth.controller.country_controller import CountryController

country_bp = Blueprint("countries", __name__, url_prefix="/api/countries")
controller = CountryController()

country_bp.add_url_rule("", view_func=controller.get_all, methods=["GET"])
country_bp.add_url_rule("/<int:country_id>", view_func=controller.get_by_id, methods=["GET"])
country_bp.add_url_rule("", view_func=controller.create, methods=["POST"])
country_bp.add_url_rule("/<int:country_id>", view_func=controller.update, methods=["PUT"])
country_bp.add_url_rule("/<int:country_id>", view_func=controller.delete, methods=["DELETE"])