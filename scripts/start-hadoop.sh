
#!/bin/bash

set -e

ROLE="${NODE_ROLE:-worker}"

echo "=================================="
echo "Starting Hadoop node"
echo "Node role: $ROLE"
echo "=================================="

if [ "$ROLE" = "master" ]; then
    echo "Starting HDFS NameNode..."
    hdfs --daemon start namenode
fi

echo "Starting HDFS DataNode..."
hdfs --daemon start datanode

if [ "$ROLE" = "master" ]; then
    echo "Starting YARN ResourceManager..."
    yarn --daemon start resourcemanager
fi

echo "Starting YARN NodeManager..."
yarn --daemon start nodemanager

echo "=================================="
echo "Hadoop services started."
echo "=================================="

tail -f /dev/null

