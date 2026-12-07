from typing import List, Dict, Any
from app.my_project.utils.db_connection import get_db_connection
from app.my_project.auth.domain.pilot import Pilot

class PilotDAO:
    def find_all(self) -> List[Pilot]:
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM pilot")
        rows = cursor.fetchall()
        cursor.close()
        conn.close()
        return [Pilot(**row) for row in rows]

    def get_pilot_qualifications(self, pilot_id: int) -> List[Dict[str, Any]]:
        """Вибірка зі стикувальної таблиці зв'язку M:M (4НФ): усі допущені моделі літаків для пілота"""
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)
        sql = """
            SELECT
                p.pilot_id,
                p.first_name,
                p.last_name,
                am.model_id,
                am.model_name,
                am.manufacturer,
                paq.issue_date
            FROM pilot_aircraft_qualification paq
            JOIN pilot p ON paq.pilot_id = p.pilot_id
            JOIN aircraft_model am ON paq.model_id = am.model_id
            WHERE p.pilot_id = %s
        """
        cursor.execute(sql, (pilot_id,))
        rows = cursor.fetchall()
        cursor.close()
        conn.close()
        return rows

    def get_all_pilots_with_models(self) -> List[Dict[str, Any]]:
        """Вибірка всіх зв'язків M:M між пілотами та моделями літаків"""
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)
        sql = """
            SELECT
                p.pilot_id,
                CONCAT(p.first_name, ' ', p.last_name) AS pilot_name,
                am.model_id,
                am.model_name,
                paq.issue_date
            FROM pilot_aircraft_qualification paq
            JOIN pilot p ON paq.pilot_id = p.pilot_id
            JOIN aircraft_model am ON paq.model_id = am.model_id
            ORDER BY p.pilot_id
        """
        cursor.execute(sql)
        rows = cursor.fetchall()
        cursor.close()
        conn.close()
        return rows
    