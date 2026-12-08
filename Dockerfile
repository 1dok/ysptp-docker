
FROM python:3.12-alpine

ENV TZ=Asia/Shanghai \
    PYTHONUNBUFFERED=1 \
    YSP_DATA_DIR=/app/data \
    HOST=127.0.0.1 \
    YSP_ENGINE_PORT=18787

RUN apk add --no-cache \
    nodejs \
    ffmpeg \
    tzdata \
    ca-certificates \
    && cp /usr/share/zoneinfo/Asia/Shanghai /etc/localtime \
    && echo "Asia/Shanghai" > /etc/timezone \
    && mkdir -p /app/data

WORKDIR /app

COPY . /app/

EXPOSE 8767

VOLUME ["/app/data"]

CMD ["python3", "-u", "/app/ysp-live.py", "8767", "--bind", "0.0.0.0", "--engine-port", "18787", "--data-dir", "/app/data"]
