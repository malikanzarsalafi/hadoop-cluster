
FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

ARG HADOOP_UID=1000
ARG HADOOP_GID=1000

RUN apt-get update && apt-get install -y \
    openjdk-17-jdk \
    openssh-client \
    openssh-server \
    curl \
    wget \
    rsync \
    net-tools \
    iputils-ping \
    procps \
    vim \
    && rm -rf /var/lib/apt/lists/*

ENV JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
ENV HADOOP_VERSION=3.5.0
ENV HADOOP_HOME=/opt/hadoop
ENV HADOOP_CONF_DIR=/opt/hadoop/etc/hadoop
ENV HADOOP_LOG_DIR=/opt/hadoop/logs
ENV PATH=$PATH:$HADOOP_HOME/bin:$HADOOP_HOME/sbin

RUN wget -q \
    https://archive.apache.org/dist/hadoop/common/hadoop-${HADOOP_VERSION}/hadoop-${HADOOP_VERSION}.tar.gz \
    -O /tmp/hadoop.tar.gz \
    && tar -xzf /tmp/hadoop.tar.gz -C /opt \
    && mv /opt/hadoop-${HADOOP_VERSION} ${HADOOP_HOME} \
    && rm /tmp/hadoop.tar.gz

RUN groupadd --gid ${HADOOP_GID} hadoop \
    && useradd --uid ${HADOOP_UID} --gid ${HADOOP_GID} \
       --create-home --shell /bin/bash hadoop \
    && mkdir -p /run/sshd /opt/hadoop/logs \
       /data/namenode /data/datanode \
    && chown -R hadoop:hadoop /opt/hadoop/logs \
       /home/hadoop /data/namenode /data/datanode

USER hadoop

WORKDIR /opt/hadoop

CMD ["bash"]

