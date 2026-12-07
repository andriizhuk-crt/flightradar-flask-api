from typing import Dict, Any
from app.my_project.utils.db_connection import get_db_connection


class StoredProgramsDAO:
    def _call_procedure(self, proc_name: str, args: tuple = (), commit: bool = True) -> Dict[str, Any]:
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)
        result: Dict[str, Any] = {}
        try:
            cursor.callproc(proc_name, args)
            for res in cursor.stored_results():
                row = res.fetchone()
                if row:
                    if isinstance(row, dict):
                        result = row
                    else:
                        columns = [col[0] for col in res.description]
                        result = dict(zip(columns, row))
            if commit:
                conn.commit()
        finally:
            cursor.close()
            conn.close()
        return result

    def insert_pilot_note(self, pilot_id: int, note_text: str, severity: int) -> Dict[str, Any]:
        return self._call_procedure("sp_insert_pilot_note", (pilot_id, note_text, severity))

    def add_pilot_qualification_by_names(self, pilot_name: str, model_name: str, issue_date: str) -> Dict[str, Any]:
        return self._call_procedure(
            "sp_add_pilot_qualification_by_names",
            (pilot_name, model_name, issue_date),
        )

    def insert_ten_notes(self, pilot_id: int) -> Dict[str, Any]:
        return self._call_procedure("sp_insert_ten_notes", (pilot_id,))

    def get_avg_note_severity(self) -> Dict[str, Any]:
        row = self._call_procedure("sp_get_avg_note_severity", (), commit=False)
        avg_val = row.get("average_severity", 0)
        return {"average_severity": float(avg_val) if avg_val is not None else 0.0}

    def split_notes_randomly(self) -> Dict[str, Any]:
        return self._call_procedure("sp_split_notes_randomly", ())