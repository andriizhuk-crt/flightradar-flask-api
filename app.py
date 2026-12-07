from flask import Flask
from app.my_project.auth.route.country_route import country_bp
from app.my_project.auth.route.airport_route import airport_bp
from app.my_project.auth.route.pilot_route import pilot_bp
from app.my_project.auth.route.stored_programs_route import stored_programs_bp

def create_app() -> Flask:
    app = Flask(__name__)

    app.register_blueprint(country_bp)
    app.register_blueprint(airport_bp)
    app.register_blueprint(pilot_bp)
    app.register_blueprint(stored_programs_bp)
    
    return app

if __name__ == "__main__":
    app = create_app()
    app.run(debug=True, host="127.0.0.1", port=5000)
    