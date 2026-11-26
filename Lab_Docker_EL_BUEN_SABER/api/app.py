import os
from flask import Flask, request, jsonify
import psycopg2
from dotenv import load_dotenv

load_dotenv()
app = Flask(__name__)

def get_conn():
    return psycopg2.connect(
        host=os.getenv("DB_HOST", "db"),
        port=int(os.getenv("DB_PORT", "5432")),
        dbname=os.getenv("DB_NAME", "elbuensaber_prod"),
        user=os.getenv("DB_USER", "app_saas_admin"),
        password=os.getenv("DB_PASSWORD", "lab_app_pass"),
    )

@app.route("/health")
def health():
    return jsonify({"status": "ok", "service": "elbuensaber-saas-api-lab", "tls": False})

# R-06: Endpoint deliberadamente vulnerable a Inyección SQL (consulta dinámica concatenada sin parametrizar)
@app.route("/api/notas")
def get_notas():
    est_id = request.args.get("estudiante_id", "1")
    query = f"SELECT id_calificacion, id_universidad, id_estudiante, materia, nota, gestion FROM calificaciones WHERE id_estudiante = {est_id};"
    try:
        conn = get_conn()
        cur = conn.cursor()
        cur.execute(query)
        rows = cur.fetchall()
        cur.close()
        conn.close()
        return jsonify({
            "query_ejecutada": query,
            "resultados": [
                {"id": r[0], "universidad": r[1], "estudiante": r[2], "materia": r[3], "nota": float(r[4]), "gestion": r[5]}
                for r in rows
            ],
        })
    except Exception as e:
        return jsonify({"error": str(e), "query_ejecutada": query}), 500

# R-04: Endpoint HTTP sin TLS para demostrar tráfico de credenciales en texto plano (Wireshark / tshark)
@app.route("/api/login", methods=["POST"])
def login():
    data = request.get_json(silent=True) or request.form.to_dict()
    usuario = data.get("usuario", "")
    clave = data.get("password", "")
    return jsonify({"mensaje": "Autenticación procesada sobre HTTP sin cifrado TLS (laboratorio)", "usuario": usuario, "ok": bool(usuario and clave)})

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)
