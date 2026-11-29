from flask import Blueprint
from app.my_project.auth.controller.pilot_controller import PilotController

pilot_bp = Blueprint("pilots", __name__, url_prefix="/api/pilots")
controller = PilotController()

pilot_bp.add_url_rule("", view_func=controller.get_all, methods=["GET"])
pilot_bp.add_url_rule("/<int:pilot_id>/qualifications", view_func=controller.get_pilot_qualifications, methods=["GET"])
pilot_bp.add_url_rule("/qualifications", view_func=controller.get_all_pilots_with_models, methods=["GET"])