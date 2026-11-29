from typing import List, Optional
from app.my_project.utils.db_connection import get_db_connection
from app.my_project.auth.domain.airport import Airport

class AirportDAO:
    def find_all(self) -> List[Airport]:
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM airport")
        rows = cursor.fetchall()
        cursor.close()
        conn.close()
        return [Airport(**row) for row in rows]

    def find_by_id(self, airport_id: int) -> Optional[Airport]:
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM airport WHERE airport_id = %s", (airport_id,))
        row = cursor.fetchone()
        cursor.close()
        conn.close()
        return Airport(**row) if row else None

    def find_by_country_id(self, country_id: int) -> List[Airport]:
        """Вибірка зі сторони зв'язку M:1 (усі аеропорти конкретної країни)"""
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM airport WHERE country_id = %s", (country_id,))
        rows = cursor.fetchall()
        cursor.close()
        conn.close()
        return [Airport(**row) for row in rows]

    def create(self, airport: Airport) -> Airport:
        conn = get_db_connection()
        cursor = conn.cursor()
        sql = """
            INSERT INTO airport (name, iata_code, icao_code, city, country_id)
            VALUES (%s, %s, %s, %s, %s)
        """
        cursor.execute(sql, (airport.name, airport.iata_code, airport.icao_code,
                             airport.city, airport.country_id))
        conn.commit()
        airport.airport_id = cursor.lastrowid
        cursor.close()
        conn.close()
        return airport

    def update(self, airport_id: int, airport: Airport) -> bool:
        conn = get_db_connection()
        cursor = conn.cursor()
        sql = """
            UPDATE airport
            SET name = %s, iata_code = %s, icao_code = %s, city = %s, country_id = %s
            WHERE airport_id = %s
        """
        cursor.execute(sql, (airport.name, airport.iata_code, airport.icao_code,
                             airport.city, airport.country_id, airport_id))
        conn.commit()
        updated = cursor.rowcount > 0
        cursor.close()
        conn.close()
        return updated

    def delete(self, airport_id: int) -> bool:
        conn = get_db_connection()
        cursor = conn.cursor()
        cursor.execute("DELETE FROM airport WHERE airport_id = %s", (airport_id,))
        conn.commit()
        deleted = cursor.rowcount > 0
        cursor.close()
        conn.close()
        return deleted