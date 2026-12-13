FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    IDA_EDC_DATA_DIR=/tmp/ida-edc-data \
    IDA_EDC_HTTPS_ONLY=1

WORKDIR /tmp
COPY ida-edc-deploy-parts/ /tmp/ida-edc-parts/

# Reassemble the verified ZIP from text-safe GitHub chunks and validate it
# before copying the application into the runtime image.
RUN set -eu; \
    cd /tmp/ida-edc-parts; \
    head -c 2000 part-013c.fix > /tmp/part-013c; \
    head -c 2000 part-014a.fix > /tmp/part-014a; \
    head -c 2000 part-014b.fix > /tmp/part-014b; \
    cat \
      part-001.b64 \
      part-002a.fix part-002b.fix part-002c.fix part-002d.fix \
      part-003.b64 part-004.b64 \
      part-005a.fix part-005b.fix part-005c.fix \
      part-006.b64 \
      part-007a.fix part-007b.fix part-007c.fix \
      part-008.b64 part-009.b64 part-010.b64 part-011.b64 part-012.b64 \
      part-013a.fix part-013b.fix /tmp/part-013c \
      /tmp/part-014a /tmp/part-014b part-014c.fix \
      > /tmp/ida-research-edc.b64; \
    test "$(wc -c < /tmp/ida-research-edc.b64)" -eq 82116; \
    base64 -d /tmp/ida-research-edc.b64 > /tmp/ida-research-edc.zip; \
    unzip -t /tmp/ida-research-edc.zip; \
    mkdir -p /app; \
    unzip -q /tmp/ida-research-edc.zip -d /tmp/ida-source; \
    cp -a /tmp/ida-source/ida-research-edc-website/. /app/; \
    rm -rf /tmp/ida-edc-parts /tmp/ida-source /tmp/ida-research-edc.zip /tmp/ida-research-edc.b64 /tmp/part-013c /tmp/part-014a /tmp/part-014b

WORKDIR /app
RUN pip install --no-cache-dir -r requirements.txt

EXPOSE 10000
CMD ["sh", "-c", "uvicorn app.main:app --host 0.0.0.0 --port ${PORT:-10000}"]
