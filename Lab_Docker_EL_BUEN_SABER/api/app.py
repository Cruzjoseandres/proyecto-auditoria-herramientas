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
    return jsonify({
        "status": "ok",
        "service": "elbuensaber-saas-api-lab",
        "empresa": "EL BUEN SABER",
        "tls": False,
        "entorno": "laboratorio-simulado",
    })


@app.route("/api/universidades")
def list_universidades():
    conn = get_conn()
    cur = conn.cursor()
    cur.execute("""
        SELECT u.id_universidad, u.nombre, u.ciudad, u.estado_contrato,
               COUNT(DISTINCT e.id_estudiante) AS total_estudiantes
        FROM universidades u
        LEFT JOIN estudiantes e ON e.id_universidad = u.id_universidad
        GROUP BY u.id_universidad, u.nombre, u.ciudad, u.estado_contrato
        ORDER BY u.id_universidad;
    """)
    rows = cur.fetchall()
    cur.close()
    conn.close()
    return jsonify({
        "total_universidades": len(rows),
        "universidades": [
            {
                "id": r[0],
                "nombre": r[1],
                "ciudad": r[2],
                "estado_contrato": r[3],
                "estudiantes_registrados": r[4],
            }
            for r in rows
        ],
    })


# R-06 / HAL-06: Endpoint deliberadamente vulnerable a Inyección SQL (consulta dinámica concatenada sin parametrizar)
@app.route("/api/notas")
def get_notas():
    est_id = request.args.get("estudiante_id", "1")
    query = (
        "SELECT id_calificacion, id_universidad, id_estudiante, materia, nota, gestion "
        f"FROM calificaciones WHERE id_estudiante = {est_id};"
    )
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
                {
                    "id": r[0],
                    "universidad": r[1],
                    "estudiante": r[2],
                    "materia": r[3],
                    "nota": float(r[4]),
                    "gestion": r[5],
                }
                for r in rows
            ],
        })
    except Exception as e:
        return jsonify({"error": str(e), "query_ejecutada": query}), 500


# R-04 / HAL-04: Endpoint HTTP sin TLS para demostrar tráfico de credenciales en texto plano (Wireshark / tshark)
@app.route("/api/login", methods=["POST"])
def login():
    data = request.get_json(silent=True) or request.form.to_dict()
    usuario = data.get("usuario", "")
    clave = data.get("password", "")
    return jsonify({
        "mensaje": "Autenticación procesada sobre HTTP sin cifrado TLS (laboratorio EL BUEN SABER)",
        "usuario": usuario,
        "ok": bool(usuario and clave),
    })


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)
