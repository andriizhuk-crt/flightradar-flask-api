from http import HTTPStatus
from flask import Blueprint, jsonify, request, make_response
from mysql.connector import Error as MySQLError
from app.my_project.auth.controller.stored_programs_controller import StoredProgramsController

stored_programs_bp = Blueprint("stored_programs", __name__, url_prefix="/api/sp")
controller = StoredProgramsController()


@stored_programs_bp.post("/pilot-note")
def insert_pilot_note():
    data = request.get_json()
    try:
        result = controller.insert_pilot_note(
            data["pilot_id"], data["note_text"], data.get("severity", 1)
        )
        return make_response(jsonify(result), HTTPStatus.CREATED)
    except MySQLError as e:
        return make_response(jsonify({"error": e.msg}), HTTPStatus.BAD_REQUEST)


@stored_programs_bp.post("/pilot-qualification")
def add_pilot_qualification():
    data = request.get_json()
    try:
        result = controller.add_pilot_qualification_by_names(
            data["pilot_name"], data["model_name"], data["issue_date"]
        )
        return make_response(jsonify(result), HTTPStatus.CREATED)
    except MySQLError as e:
        return make_response(jsonify({"error": e.msg}), HTTPStatus.BAD_REQUEST)


@stored_programs_bp.post("/pilot-note/ten")
def insert_ten_notes():
    data = request.get_json()
    try:
        result = controller.insert_ten_notes(data["pilot_id"])
        return make_response(jsonify(result), HTTPStatus.CREATED)
    except MySQLError as e:
        return make_response(jsonify({"error": e.msg}), HTTPStatus.BAD_REQUEST)


@stored_programs_bp.get("/pilot-note/avg-severity")
def get_avg_severity():
    result = controller.get_avg_note_severity()
    return make_response(jsonify(result), HTTPStatus.OK)


@stored_programs_bp.post("/pilot-note/split")
def split_notes_randomly():
    result = controller.split_notes_randomly()
    return make_response(jsonify(result), HTTPStatus.OK)
