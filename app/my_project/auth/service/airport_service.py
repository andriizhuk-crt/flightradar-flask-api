from typing import List, Optional
from app.my_project.auth.dao.airport_dao import AirportDAO
from app.my_project.auth.domain.airport import Airport

class AirportService:
    def __init__(self):
        self.dao = AirportDAO()

    def get_all(self) -> List[Airport]:
        return self.dao.find_all()

    def get_by_id(self, airport_id: int) -> Optional[Airport]:
        return self.dao.find_by_id(airport_id)

    def get_by_country_id(self, country_id: int) -> List[Airport]:
        return self.dao.find_by_country_id(country_id)

    def create(self, airport: Airport) -> Airport:
        return self.dao.create(airport)

    def update(self, airport_id: int, airport: Airport) -> bool:
        return self.dao.update(airport_id, airport)

    def delete(self, airport_id: int) -> bool:
        return self.dao.delete(airport_id)