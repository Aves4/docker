FROM ubuntu:22.04
LABEL maintainer="avez"
ENV TOMCAT_VERSION=9.0.115
ENV CATALINA_HOME=/opt/tomcat
RUN apt-get update && \
apt-get install -y openjdk-17-jdk tar wget &&\
rm -rf /var/lib/apt/lists/*
RUN wget https://dlcdn.apache.org/tomcat/tomcat-9/v9.0.115/bin/apache-tomcat-9.0.115.tar.gz && \
    tar -xzf apache-tomcat-${TOMCAT_VERSION}.tar.gz &&\
    mv apache-tomcat-${TOMCAT_VERSION} ${CATALINA_HOME} &&\
    rm apache-tomcat-${TOMCAT_VERSION}.tar.gz
COPY Amazon.war ${CATALINA_HOME}/webapps
ENTRYPOINT ["/opt/tomcat/bin/catalina.sh", "run"]
EXPOSE 8080

