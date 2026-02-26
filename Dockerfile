FROM liquibase/liquibase:latest

WORKDIR /liquibase

COPY . .

CMD liquibase \
  --url=$DATABASE_URL \
  --changeLogFile=changelog.xml \
  update
