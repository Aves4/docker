FROM ubuntu:22.04
LABEL maintainer="Avez"
RUN apt-get update && \
    apt-get install -y tomcat9 openjdk-11-jdk && \
    rm -rf /var/lib/apt/lists/*

RUN mkdir dir1
RUN mkdir dir2
WORKDIR /dir1
RUN touch f1 f2
WORKDIR /dir2
RUN touch f3
ENTRYPOINT ["/usr/share/tomcat9/bin/catalina.sh", "run"]
