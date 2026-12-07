from typing import Dict, Any
from app.my_project.auth.service.stored_programs_service import StoredProgramsService


class StoredProgramsController:
    def __init__(self):
        self._service = StoredProgramsService()

    def insert_pilot_note(self, pilot_id: int, note_text: str, severity: int) -> Dict[str, Any]:
        return self._service.insert_pilot_note(pilot_id, note_text, severity)

    def add_pilot_qualification_by_names(self, pilot_name: str, model_name: str, issue_date: str) -> Dict[str, Any]:
        return self._service.add_pilot_qualification_by_names(pilot_name, model_name, issue_date)

    def insert_ten_notes(self, pilot_id: int) -> Dict[str, Any]:
        return self._service.insert_ten_notes(pilot_id)

    def get_avg_note_severity(self) -> Dict[str, Any]:
        return self._service.get_avg_note_severity()

    def split_notes_randomly(self) -> Dict[str, Any]:
        return self._service.split_notes_randomly()
    