from typing import List, Optional
from app.my_project.utils.db_connection import get_db_connection
from app.my_project.auth.domain.country import Country

class CountryDAO:
    def find_all(self) -> List[Country]:
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM country")
        rows = cursor.fetchall()
        cursor.close()
        conn.close()
        return [Country(**row) for row in rows]

    def find_by_id(self, country_id: int) -> Optional[Country]:
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM country WHERE country_id = %s", (country_id,))
        row = cursor.fetchone()
        cursor.close()
        conn.close()
        return Country(**row) if row else None

    def create(self, country: Country) -> Country:
        conn = get_db_connection()
        cursor = conn.cursor()
        sql = "INSERT INTO country (name, iso_code) VALUES (%s, %s)"
        cursor.execute(sql, (country.name, country.iso_code))
        conn.commit()
        country.country_id = cursor.lastrowid
        cursor.close()
        conn.close()
        return country

    def update(self, country_id: int, country: Country) -> bool:
        conn = get_db_connection()
        cursor = conn.cursor()
        sql = "UPDATE country SET name = %s, iso_code = %s WHERE country_id = %s"
        cursor.execute(sql, (country.name, country.iso_code, country_id))
        conn.commit()
        updated = cursor.rowcount > 0
        cursor.close()
        conn.close()
        return updated

    def delete(self, country_id: int) -> bool:
        conn = get_db_connection()
        cursor = conn.cursor()
        cursor.execute("DELETE FROM country WHERE country_id = %s", (country_id,))
        conn.commit()
        deleted = cursor.rowcount > 0
        cursor.close()
        conn.close()
        return deleted