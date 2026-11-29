from __future__ import annotations
from typing import Dict, Any

class Airport:
    def __init__(self, airport_id: int = None, name: str = "", iata_code: str = "",
                 icao_code: str = "", city: str = "", country_id: int = None):
        self.airport_id = airport_id
        self.name = name
        self.iata_code = iata_code
        self.icao_code = icao_code
        self.city = city
        self.country_id = country_id

    def put_into_dto(self) -> Dict[str, Any]:
        return {
            "airport_id": self.airport_id,
            "name": self.name,
            "iata_code": self.iata_code,
            "icao_code": self.icao_code,
            "city": self.city,
            "country_id": self.country_id
        }

    @staticmethod
    def create_from_dto(dto_dict: Dict[str, Any]) -> Airport:
        return Airport(
            name=dto_dict.get("name"),
            iata_code=dto_dict.get("iata_code"),
            icao_code=dto_dict.get("icao_code"),
            city=dto_dict.get("city"),
            country_id=dto_dict.get("country_id")
        )