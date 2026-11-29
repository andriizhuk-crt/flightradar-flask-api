from typing import List, Optional
from app.my_project.auth.dao.country_dao import CountryDAO
from app.my_project.auth.domain.country import Country

class CountryService:
    def __init__(self):
        self.dao = CountryDAO()

    def get_all(self) -> List[Country]:
        return self.dao.find_all()

    def get_by_id(self, country_id: int) -> Optional[Country]:
        return self.dao.find_by_id(country_id)

    def create(self, country: Country) -> Country:
        return self.dao.create(country)

    def update(self, country_id: int, country: Country) -> bool:
        return self.dao.update(country_id, country)

    def delete(self, country_id: int) -> bool:
        return self.dao.delete(country_id)