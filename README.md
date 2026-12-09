# Distributed Web Crawling Using Hadoop

## 1. Project Overview

This project implements a distributed web crawling and data processing system using a four-node Apache Hadoop cluster.

The system collects data from multiple dynamic websites, stores the crawled records and media files in HDFS, and transfers structured data into a relational database for analysis.

## 2. Technology Stack

- Ubuntu Linux
- Docker and Docker Compose
- Apache Hadoop 3.5.0
- HDFS (Hadoop Distributed File System)
- YARN (Yet Another Resource Negotiator)
- Tailscale VPN
- Python web crawling
- PostgreSQL database

## 3. Cluster Architecture

The project uses four Ubuntu machines connected through Tailscale.

| Node | Responsibility |
|---|---|
| Master | NameNode, ResourceManager, DataNode, NodeManager |
| Worker 1 | DataNode and NodeManager |
| Worker 2 | DataNode and NodeManager |
| Worker 3 | DataNode and NodeManager |

## 4. Docker Image

The Hadoop image is published on Docker Hub.

**Repository:** `malikanzar/hadoop-cluster`

**Version:** `3.5.0`

### Download the image

Run this command on each Ubuntu machine:

```bash
sudo docker pull malikanzar/hadoop-cluster:3.5.0
```

The Docker Hub repository must be public for teammates to pull without logging in.

### Verify the downloaded image

```bash
sudo docker images
```

Look for:

`malikanzar/hadoop-cluster   3.5.0`

## 5. Project Setup

Each team member must:

1. Install Ubuntu.
2. Install Docker Engine and Docker Compose.
3. Install and authenticate Tailscale.
4. Join the project Tailscale network.
5. Download the Hadoop image from Docker Hub.
6. Obtain their assigned worker configuration.
7. Start their Hadoop worker using the provided Docker Compose configuration.

## 6. Hadoop Configuration

- Hadoop version: 3.5.0
- HDFS replication factor: 3
- Total nodes: 4
- Distributed storage: HDFS
- Resource management: YARN

## 7. Team Responsibilities

| Role | Responsibility |
|---|---|
| Role A | Hadoop master, cluster integration and database integration |
| Role B | Worker 1 and web crawler 1 |
| Role C | Worker 2 and web crawler 2 |
| Role D | Worker 3 and web crawler 3 |

## 8. Project Requirements

- Crawl at least 1,000 records.
- Collect data from at least three dynamic websites.
- Include images, audio or video media.
- Automatically store crawled data in HDFS.
- Test HDFS redundancy by disconnecting one worker.
- Design a database with at least five tables.
- Ingest HDFS data into the database.
- Execute seven SQL queries answering business questions.

## 9. Repository Structure

```text
hadoop-cluster/
├── config/
├── scripts/
├── Dockerfile
├── docker-compose.yml
├── .gitignore
└── README.md
```

Additional folders for crawlers, database scripts and documentation will be added as development progresses.
