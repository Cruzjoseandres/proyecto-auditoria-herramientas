FROM python:3.12-slim
RUN apt-get update && apt-get install -y --no-install-recommends \
    nmap \
    postgresql-client \
    tshark \
    tcpdump \
    curl \
    git \
    && rm -rf /var/lib/apt/lists/*
RUN git clone --depth 1 https://github.com/sqlmapproject/sqlmap.git /opt/sqlmap
COPY run_audit_lab.sh /usr/local/bin/run_audit_lab.sh
COPY demo/run_demo.sh /usr/local/bin/demo
RUN sed -i 's/\r$//' /usr/local/bin/run_audit_lab.sh /usr/local/bin/demo \
    && chmod +x /usr/local/bin/run_audit_lab.sh /usr/local/bin/demo
WORKDIR /evidencias
