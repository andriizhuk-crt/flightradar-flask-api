from flask import request, jsonify
from app.my_project.auth.service.airport_service import AirportService
from app.my_project.auth.domain.airport import Airport

class AirportController:
    def __init__(self):
        self.service = AirportService()

    def get_all(self):
        airports = self.service.get_all()
        return jsonify([a.put_into_dto() for a in airports]), 200

    def get_by_id(self, airport_id: int):
        airport = self.service.get_by_id(airport_id)
        if not airport:
            return jsonify({"error": "Airport not found"}), 404
        return jsonify(airport.put_into_dto()), 200

    def get_by_country_id(self, country_id: int):
        airports = self.service.get_by_country_id(country_id)
        return jsonify([a.put_into_dto() for a in airports]), 200

    def create(self):
        data = request.get_json()
        airport = Airport.create_from_dto(data)
        created = self.service.create(airport)
        return jsonify(created.put_into_dto()), 201

    def update(self, airport_id: int):
        data = request.get_json()
        airport = Airport.create_from_dto(data)
        if not self.service.update(airport_id, airport):
            return jsonify({"error": "Airport not found"}), 404
        return jsonify({"message": "Airport updated successfully"}), 200

    def delete(self, airport_id: int):
        if not self.service.delete(airport_id):
            return jsonify({"error": "Airport not found"}), 404
        return jsonify({"message": "Airport deleted successfully"}), 200