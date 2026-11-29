from flask import jsonify
from app.my_project.auth.service.pilot_service import PilotService

class PilotController:
    def __init__(self):
        self.service = PilotService()

    def get_all(self):
        pilots = self.service.get_all()
        return jsonify([p.put_into_dto() for p in pilots]), 200

    def get_pilot_qualifications(self, pilot_id: int):
        data = self.service.get_pilot_qualifications(pilot_id)
        for row in data:
            if row.get("issue_date"):
                row["issue_date"] = str(row["issue_date"])
        return jsonify(data), 200

    def get_all_pilots_with_models(self):
        data = self.service.get_all_pilots_with_models()
        for row in data:
            if row.get("issue_date"):
                row["issue_date"] = str(row["issue_date"])
        return jsonify(data), 200