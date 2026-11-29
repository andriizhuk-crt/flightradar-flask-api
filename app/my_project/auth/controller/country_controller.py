from flask import request, jsonify
from app.my_project.auth.service.country_service import CountryService
from app.my_project.auth.domain.country import Country

class CountryController:
    def __init__(self):
        self.service = CountryService()

    def get_all(self):
        countries = self.service.get_all()
        return jsonify([c.put_into_dto() for c in countries]), 200

    def get_by_id(self, country_id: int):
        country = self.service.get_by_id(country_id)
        if not country:
            return jsonify({"error": "Country not found"}), 404
        return jsonify(country.put_into_dto()), 200

    def create(self):
        data = request.get_json()
        country = Country.create_from_dto(data)
        created = self.service.create(country)
        return jsonify(created.put_into_dto()), 201

    def update(self, country_id: int):
        data = request.get_json()
        country = Country.create_from_dto(data)
        if not self.service.update(country_id, country):
            return jsonify({"error": "Country not found"}), 404
        return jsonify({"message": "Country updated successfully"}), 200

    def delete(self, country_id: int):
        if not self.service.delete(country_id):
            return jsonify({"error": "Country not found"}), 404
        return jsonify({"message": "Country deleted successfully"}), 200