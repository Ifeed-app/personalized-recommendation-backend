FROM migrate/migrate:v4.19.0

WORKDIR /app

COPY services/user-service/db/migrations /migrations/user
COPY services/content-service/db/migrations /migrations/content
COPY services/interaction-service/db/migrations /migrations/interaction
COPY services/upload-service/db/migrations /migrations/upload

COPY infra/migrations/migrate.sh /app/migrate.sh

RUN chmod +x /app/migrate.sh

ENTRYPOINT ["/bin/sh", "/app/migrate.sh"]