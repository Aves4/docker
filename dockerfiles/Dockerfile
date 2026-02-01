FROM ubuntu:22.04
MAINTAINER Avez
RUN apt-get update
RUN mkdir testData
RUN cd testData

WORKDIR testData
RUN touch t1 t2 t3 t5

COPY test.txt .
