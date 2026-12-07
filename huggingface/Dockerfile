# Dockerfile for the Hugging Face Space: pulls the source from GitHub, then builds it.
FROM alpine/git:latest AS source
ARG REPO=https://github.com/luluilm/rapi-in.git
RUN git clone --depth 1 "$REPO" /app

# ---------- Build: compile servlets ----------
FROM tomcat:9.0-jdk17-temurin AS build
WORKDIR /app
COPY --from=source /app /app
RUN mkdir -p out/WEB-INF/classes \
 && cp -r web/. out/ \
 && rm -f out/META-INF/context.xml \
 && javac -encoding UTF-8 --release 17 \
      -cp "$CATALINA_HOME/lib/servlet-api.jar:$CATALINA_HOME/lib/jsp-api.jar:web/WEB-INF/lib/*" \
      -d out/WEB-INF/classes $(find src/java -name '*.java')

# ---------- Runtime: Tomcat + MariaDB in one container ----------
FROM tomcat:9.0-jdk17-temurin
RUN apt-get update \
 && apt-get install -y --no-install-recommends mariadb-server \
 && rm -rf /var/lib/apt/lists/* \
 && rm -rf "$CATALINA_HOME"/webapps/*
COPY --from=build /app/out "$CATALINA_HOME/webapps/ROOT"
COPY --from=build /app/database/db_rapiin.sql /opt/rapiin/db_rapiin.sql
COPY --from=build /app/docker/entrypoint.sh /opt/rapiin/entrypoint.sh
RUN sed -i 's/\r$//' /opt/rapiin/entrypoint.sh \
 && chmod +x /opt/rapiin/entrypoint.sh \
 && chown -R 1000:1000 "$CATALINA_HOME" /opt/rapiin

ENV DB_URL="jdbc:mysql://127.0.0.1:3306/db_rapiin?useSSL=false&serverTimezone=Asia/Jakarta&characterEncoding=UTF-8" \
    DB_USER="rapiin" \
    DB_PASS="rapiin" \
    TZ="Asia/Jakarta" \
    PORT="7860" \
    JAVA_OPTS="-Xms64m -Xmx256m -XX:MaxMetaspaceSize=128m"
EXPOSE 7860
CMD ["/opt/rapiin/entrypoint.sh"]
