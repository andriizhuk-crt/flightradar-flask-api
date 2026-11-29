from __future__ import annotations
from typing import Dict, Any

class Pilot:
    def __init__(self, pilot_id: int = None, first_name: str = "", last_name: str = "",
                 license_number: str = "", airline_id: int = None):
        self.pilot_id = pilot_id
        self.first_name = first_name
        self.last_name = last_name
        self.license_number = license_number
        self.airline_id = airline_id

    def put_into_dto(self) -> Dict[str, Any]:
        return {
            "pilot_id": self.pilot_id,
            "first_name": self.first_name,
            "last_name": self.last_name,
            "license_number": self.license_number,
            "airline_id": self.airline_id
        }

    @staticmethod
    def create_from_dto(dto_dict: Dict[str, Any]) -> Pilot:
        return Pilot(
            first_name=dto_dict.get("first_name"),
            last_name=dto_dict.get("last_name"),
            license_number=dto_dict.get("license_number"),
            airline_id=dto_dict.get("airline_id")
        )