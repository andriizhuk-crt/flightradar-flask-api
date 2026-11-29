from __future__ import annotations
from typing import Dict, Any

class Country:
    def __init__(self, country_id: int = None, name: str = "", iso_code: str = ""):
        self.country_id = country_id
        self.name = name
        self.iso_code = iso_code

    def put_into_dto(self) -> Dict[str, Any]:
        return {
            "country_id": self.country_id,
            "name": self.name,
            "iso_code": self.iso_code
        }

    @staticmethod
    def create_from_dto(dto_dict: Dict[str, Any]) -> Country:
        return Country(
            name=dto_dict.get("name"),
            iso_code=dto_dict.get("iso_code")
        )