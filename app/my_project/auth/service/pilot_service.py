from typing import List, Dict, Any
from app.my_project.auth.dao.pilot_dao import PilotDAO
from app.my_project.auth.domain.pilot import Pilot

class PilotService:
    def __init__(self):
        self.dao = PilotDAO()

    def get_all(self) -> List[Pilot]:
        return self.dao.find_all()

    def get_pilot_qualifications(self, pilot_id: int) -> List[Dict[str, Any]]:
        return self.dao.get_pilot_qualifications(pilot_id)

    def get_all_pilots_with_models(self) -> List[Dict[str, Any]]:
        return self.dao.get_all_pilots_with_models()