from __future__ import annotations
from typing import Dict, Any

class AircraftModel:
    def __init__(self, model_id: int = None, model_name: str = "",
                 manufacturer: str = "", cruising_speed_kmh: int = 0):
        self.model_id = model_id
        self.model_name = model_name
        self.manufacturer = manufacturer
        self.cruising_speed_kmh = cruising_speed_kmh

    def put_into_dto(self) -> Dict[str, Any]:
        return {
            "model_id": self.model_id,
            "model_name": self.model_name,
            "manufacturer": self.manufacturer,
            "cruising_speed_kmh": self.cruising_speed_kmh
        }

    @staticmethod
    def create_from_dto(dto_dict: Dict[str, Any]) -> AircraftModel:
        return AircraftModel(
            model_name=dto_dict.get("model_name"),
            manufacturer=dto_dict.get("manufacturer"),
            cruising_speed_kmh=dto_dict.get("cruising_speed_kmh")
        )