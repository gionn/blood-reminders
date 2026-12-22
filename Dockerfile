FROM python:3.14-alpine@sha256:9d944bbbe74e157fd2489f44c5217fdf29c5edde90a11f1a99626570ae0ce193
EXPOSE 8000

ENV GUNICORN_CMD_ARGS=--bind=0.0.0.0 --workers=2
ENV DEBUG="False"
ENV SQLITE_PATH="/data/db.sqlite3"
ENV ADMIN_USERNAME="admin"
ENV ADMIN_EMAIL="admin@change.me"

VOLUME [ "/data" ]

WORKDIR /usr/src/app

RUN apk --update --no-cache add postgresql-libs musl-dev postgresql-dev gcc

COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

CMD [ "./startup.sh" ]
