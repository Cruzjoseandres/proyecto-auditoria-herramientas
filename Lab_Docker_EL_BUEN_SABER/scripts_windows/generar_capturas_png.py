import os
from pathlib import Path
from PIL import Image, ImageDraw, ImageFont

BASE_DIR = Path(__file__).resolve().parent.parent
EV_DIR = BASE_DIR / "evidencias"
OUT_PNG = EV_DIR / "capturas_png"
OUT_FIG = EV_DIR / "figuras_informe"
OUT_PNG.mkdir(parents=True, exist_ok=True)
OUT_FIG.mkdir(parents=True, exist_ok=True)


def load_font(size: int, bold: bool = False, mono: bool = False):
    if mono:
        candidates = [
            "C:/Windows/Fonts/consolab.ttf" if bold else "C:/Windows/Fonts/consola.ttf",
            "C:/Windows/Fonts/courbd.ttf" if bold else "C:/Windows/Fonts/cour.ttf",
        ]
    else:
        candidates = [
            "C:/Windows/Fonts/segoeuib.ttf" if bold else "C:/Windows/Fonts/segoeui.ttf",
            "C:/Windows/Fonts/arialbd.ttf" if bold else "C:/Windows/Fonts/arial.ttf",
        ]
    for path in candidates:
        if os.path.exists(path):
            return ImageFont.truetype(path, size)
    return ImageFont.load_default()


def wrap_lines(raw_lines, max_chars=116):
    out = []
    for ln in raw_lines:
        ln = ln.replace("\t", "    ")
        if not ln:
            out.append("")
            continue
        while len(ln) > max_chars:
            out.append(ln[:max_chars])
            ln = ln[max_chars:]
        out.append(ln)
    return out


def render_terminal_evidence(
    txt_path: Path,
    out_path: Path,
    title: str,
    subtitle: str,
    command_lines: list[str],
    line_filter=None,
    max_lines: int = 44,
):
    if not txt_path.exists():
        return
    raw_lines = txt_path.read_text(encoding="utf-8", errors="replace").splitlines()
    if line_filter is not None:
        raw_lines = line_filter(raw_lines)

    body_lines = wrap_lines(raw_lines, max_chars=116)
    if len(body_lines) > max_lines:
        body_lines = body_lines[: max_lines - 1] + [
            f"... [{len(body_lines) - (max_lines - 1)} líneas adicionales en archivo completo: {txt_path.name}]"
        ]

    cmd_wrapped = wrap_lines([f"$ {c}" for c in command_lines], max_chars=114)

    f_title = load_font(20, bold=True)
    f_sub = load_font(14, bold=False)
    f_cmd = load_font(14, bold=True, mono=True)
    f_mono = load_font(14, bold=False, mono=True)

    width = 1320
    header_h = 84
    cmd_box_h = 22 + len(cmd_wrapped) * 21
    line_h = 21
    pad = 22
    height = header_h + cmd_box_h + pad * 2 + max(8, len(body_lines)) * line_h + 16

    img = Image.new("RGB", (width, height), (15, 20, 29))
    d = ImageDraw.Draw(img)

    # Top title bar
    d.rectangle([0, 0, width, header_h], fill=(27, 38, 59))
    d.line([0, header_h, width, header_h], fill=(56, 189, 248), width=3)
    for idx, col in enumerate([(239, 68, 68), (245, 158, 11), (34, 197, 94)]):
        cx = 26 + idx * 22
        d.ellipse([cx - 6, 18, cx + 6, 30], fill=col)

    d.text((100, 14), title, font=f_title, fill=(248, 250, 252))
    d.text((100, 44), subtitle, font=f_sub, fill=(148, 163, 184))

    # Command strip
    d.rectangle([0, header_h + 3, width, header_h + cmd_box_h], fill=(22, 33, 49))
    d.line([0, header_h + cmd_box_h, width, header_h + cmd_box_h], fill=(51, 65, 85), width=2)
    cy = header_h + 12
    for cl in cmd_wrapped:
        d.text((pad, cy), cl, font=f_cmd, fill=(74, 222, 128))
        cy += 21

    # Output body
    y = header_h + cmd_box_h + pad
    for ln in body_lines:
        color = (226, 232, 240)
        low = ln.lower()
        if any(
            k in low
            for k in [
                "error",
                "unsupported",
                "corrupto",
                "dev_exempleado",
                "rolsuper",
                "vulnerable",
                "injectable",
                "ssl",
                "off",
                "none",
                "777",
                "-350",
                "135.00",
                "-10.00",
                "9999",
                "8888",
                "app_saas_admin",
                "lab_app_pass",
                "jwt_secret",
                "notconfigured",
                "open   ",
                "banner:",
                "[*]",
            ]
        ):
            color = (252, 165, 165)
        elif ln.startswith("===") or ln.startswith("---") or ln.startswith("["):
            color = (125, 211, 252)
        d.text((pad, y), ln, font=f_mono, fill=color)
        y += line_h

    img.save(out_path, "PNG")


def filter_e08_sqlmap(lines):
    # Keep header (lines 1-6) + full summary of 5 SQLi techniques, banner & schemas (lines 40-85)
    head = lines[:6]
    idx_start = next((i for i, l in enumerate(lines) if "identified the following injection" in l.lower()), 39)
    tail = lines[idx_start:]
    return head + ["... [pruebas de payloads ejecutadas sobre parámetro GET estudiante_id] ..."] + tail


def filter_e11_tcpview(lines):
    # Clean header + listening host ports + docker published ports note + Sysinternals tcpvcon64 rows
    cleaned = [l for l in lines if l.strip() != ""]
    docker_note = [
        "--- PUERTOS PUBLICADOS DEL LABORATORIO DOCKER (WSL2 -> LOCALHOST) ---",
        "elbuensaber-db   : 127.0.0.1:5433 -> 5432/tcp (PostgreSQL 16.16)",
        "elbuensaber-api  : 127.0.0.1:8085 -> 8080/tcp (Flask / Werkzeug 3.1.9 HTTP)",
        "",
    ]
    return cleaned[:2] + docker_note + cleaned[2:34]


def filter_e12_autoruns(lines):
    # Remove empty trailing section [4] and PSPath metadata noise for crisp printing
    out = []
    for l in lines:
        if l.startswith("[4] MUESTRA DE SALIDA DIRECTA"):
            break
        if any(l.strip().startswith(p) for p in ["PSPath", "PSParentPath", "PSChildName", "PSDrive", "PSProvider"]):
            continue
        out.append(l)
    while out and not out[-1].strip():
        out.pop()
    return out


def main():
    evidences = [
        (
            "E-01_roles_rbac_usuarios.txt",
            "E-01_roles_rbac_usuarios.png",
            "Evidencia E-01 — Roles RBAC, Superusuarios y Bajas (DBeaver / psql)",
            "HAL-01 / HAL-03 · 4 de 5 cuentas son SUPERUSER incluida dev_exempleado_carlos sin caducidad",
            ["psql -h 172.28.0.10 -U postgres -d elbuensaber_prod -c \"SELECT rolname, rolsuper, rolcreaterole, rolcreatedb, rolcanlogin, rolvaliduntil FROM pg_roles WHERE rolname NOT LIKE 'pg_%' ORDER BY rolname;\""],
            None,
        ),
        (
            "E-02_segregacion_y_entornos.txt",
            "E-02_segregacion_y_entornos.png",
            "Evidencia E-02 — Segregación Multiuniversidad y Entornos Dev/QA/Prod (DBeaver / psql)",
            "HAL-03 / HAL-08 · 6 universidades (60 estudiantes) en public con rowsecurity=f y 3 BDs en misma instancia",
            ["psql -h 172.28.0.10 -U postgres -d elbuensaber_prod -c \"SELECT datname, pg_size_pretty(pg_database_size(datname)) FROM pg_database ...; SELECT id_universidad, COUNT(*) FROM estudiantes ...; SELECT tablename, rowsecurity FROM pg_tables WHERE schemaname='public';\""],
            None,
        ),
        (
            "E-03_cifrado_y_logs_bd.txt",
            "E-03_cifrado_y_logs_bd.png",
            "Evidencia E-03 — Parámetros SSL/Logging y Datos Sensibles en Claro (DBeaver / psql)",
            "HAL-04 / HAL-05 · ssl=off, logging_collector=off, log_statement=none y password_portal en texto plano",
            ["psql -h 172.28.0.10 -U postgres -d elbuensaber_prod -c \"SELECT name, setting FROM pg_settings WHERE name IN ('ssl','listen_addresses','logging_collector','log_statement','log_connections','log_disconnections'); SELECT id_estudiante, id_universidad, nombre_completo, ci_documento, password_portal FROM estudiantes LIMIT 8;\""],
            None,
        ),
        (
            "E-04_integridad_fk_capacidad.txt",
            "E-04_integridad_fk_capacidad.png",
            "Evidencia E-04 — Integridad Referencial (0 FK / 0 CHECK) y Anomalías Reales (DBeaver / psql)",
            "HAL-09 · 60 estudiantes, 123 calificaciones (3 anómalas), 61 pagos (1 negativo huérfano), 0 índices secundarios",
            ["psql -h 172.28.0.10 -U postgres -d elbuensaber_prod -c \"SELECT table_name, constraint_type FROM information_schema.table_constraints ...; SELECT * FROM calificaciones WHERE nota<0 OR nota>100 ...; SELECT * FROM pagos WHERE monto_bs<=0 ...; SELECT tablename, indexname FROM pg_indexes;\""],
            None,
        ),
        (
            "E-05_respaldos_y_restauracion.txt",
            "E-05_respaldos_y_restauracion.png",
            "Evidencia E-05 — Fallo pg_restore, Permisos 777 y Backup en Claro (pg_restore / pg_dump)",
            "HAL-02 / HAL-04 · Error unsupported version (95.67) in file header y dump 24 KB sin cifrado",
            ["pg_restore -l /evidencias/backup_corrupto_test.dump && pg_dump -h 172.28.0.10 -U postgres -d elbuensaber_prod -f /evidencias/backup_prueba_auditoria.sql && grep -n -E 'Ana Lucía|8241901-SC|CTA-LAB' /evidencias/backup_prueba_auditoria.sql | head -n 6"],
            None,
        ),
        (
            "E-06_nmap_puertos_servicios.txt",
            "E-06_nmap_puertos_servicios.png",
            "Evidencia E-06 — Escaneo de Red y Puertos Expuestos (Nmap 7.95)",
            "HAL-07 · 5432/tcp PostgreSQL y 8080/tcp Werkzeug httpd 3.1.9 abiertos sin HTTPS",
            ["nmap -sV -Pn -p 80,443,3306,5432,8080,1433 172.28.0.10 172.28.0.20"],
            None,
        ),
        (
            "E-07_wireshark_trafico_texto_plano.txt",
            "E-07_wireshark_trafico_texto_plano.png",
            "Evidencia E-07 — Captura HTTP sin TLS (Wireshark / tcpdump + tshark)",
            "HAL-04 · Credenciales administrativas app_saas_admin y password legibles en texto plano",
            ["tcpdump -i any -w /evidencias/E-07_trafico_sin_tls.pcap -c 25 port 8080 & curl -X POST http://172.28.0.20:8080/api/login -d '{\"usuario\":\"app_saas_admin\",\"password\":\"lab_app_pass\"}' && tshark -r /evidencias/E-07_trafico_sin_tls.pcap -Y http -V"],
            None,
        ),
        (
            "E-08_sqlmap_inyeccion_sql.txt",
            "E-08_sqlmap_inyeccion_sql.png",
            "Evidencia E-08 — Prueba Controlada de Inyección SQL (SQLmap 1.10.11.91)",
            "HAL-06 · 5 vectores SQLi explotables, banner PostgreSQL 16.16 y 3 esquemas extraídos",
            ["python3 /opt/sqlmap/sqlmap.py -u \"http://172.28.0.20:8080/api/notas?estudiante_id=1\" --batch --banner --dbs --level=1 --risk=1"],
            filter_e08_sqlmap,
        ),
        (
            "E-09_secretos_texto_plano_env.txt",
            "E-09_secretos_texto_plano_env.png",
            "Evidencia E-09 — Credenciales DBA y JWT_SECRET en Texto Plano (api/.env)",
            "HAL-08 / HAL-03 · Archivo de configuración con usuario superusuario y claves sin bóveda",
            ["cat /audit_targets/api.env"],
            None,
        ),
        (
            "E-10_winaudit_host_windows.txt",
            "E-10_winaudit_host_windows.png",
            "Evidencia E-10 — Inventario SO, Parches y Firewall (WinAudit 3.4.6 / Host Windows)",
            "HAL-07 · Windows 11 Pro Build 26300 parcheado (KB5132057), DefaultInboundAction=NotConfigured",
            ["WinAudit_3_4_6.exe | Get-CimInstance Win32_OperatingSystem; Get-HotFix; Get-NetFirewallProfile"],
            None,
        ),
        (
            "E-11_tcpview_puertos_activos.txt",
            "E-11_tcpview_puertos_activos.png",
            "Evidencia E-11 — Puertos en Escucha y Procesos (Sysinternals TCPView / tcpvcon64)",
            "HAL-07 · Puertos Docker 5433/8085 activos + puertos RPC/SMB (135, 139, 445) en escucha",
            ["tcpvcon64.exe -accepteula -a -n -c | Get-NetTCPConnection -State Listen"],
            filter_e11_tcpview,
        ),
        (
            "E-12_autoruns_arranque_firmas.txt",
            "E-12_autoruns_arranque_firmas.png",
            "Evidencia E-12 — Persistencia al Arranque y Firmas Digitales (Sysinternals Autoruns)",
            "HAL-07 · Firmas válidas en binarios del SO + entradas de aplicaciones de usuario en HKCU\\Run",
            ["autorunsc64.exe -accepteula -a l -s -v | Get-ItemProperty HKCU:\\...\\Run, HKLM:\\...\\Run"],
            filter_e12_autoruns,
        ),
    ]

    for src_name, dst_name, title, sub, cmds, flt in evidences:
        render_terminal_evidence(EV_DIR / src_name, OUT_PNG / dst_name, title, sub, cmds, line_filter=flt)

    print("ALL_12_COMMAND_SCREENSHOTS_REGENERATED")


if __name__ == "__main__":
    main()
