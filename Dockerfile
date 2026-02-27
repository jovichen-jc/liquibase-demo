FROM liquibase/liquibase:5.0

# 下載 PostgreSQL JDBC Driver
ADD https://jdbc.postgresql.org/download/postgresql-42.7.3.jar /liquibase/lib/

WORKDIR /liquibase

COPY . .

CMD liquibase \
  --url=$DATABASE_URL \
  --changeLogFile=changelog.xml \
  update
