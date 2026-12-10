# Hadoop Cluster – Team Best Practices & Operating Guidelines

## 1. General Rules

All team members must follow these guidelines whenever working on the Hadoop cluster.

- Always use Ubuntu for Hadoop-related operations.
- Always connect to Tailscale before starting Hadoop.
- Ensure Docker is running before starting containers.
- Use the existing project configuration files.
- Do not modify Hadoop configuration files without informing the project coordinator (Anzar).
- Keep your computer connected to the internet while participating in the cluster.
- Do not shut down your computer while Hadoop operations are still running.
- Communicate with the team before starting maintenance or shutting down a node.

## 2. Best Practices – Starting the Project

Follow these steps whenever you start working.

### Step 1: Start Ubuntu

Open your Ubuntu terminal.

### Step 2: Start Tailscale

```bash
sudo systemctl start tailscaled
```

Verify the connection:

```bash
tailscale status
tailscale ip -4
```

Check connectivity with the master:

```bash
tailscale ping 100.81.223.106
```

Make sure the master is reachable before proceeding.

### Step 3: Start Docker

```bash
sudo systemctl start docker
```

Verify Docker:

```bash
sudo docker ps
```

### Step 4: Navigate to the project directory

```bash
cd ~/hadoop-cluster
```

### Step 5: Start your assigned Hadoop node

Use the appropriate configuration file.

**Utkarsh:**
```bash
sudo docker compose -f docker-compose.utkarsh.yml up -d
```

**Lucia:**
```bash
sudo docker compose -f docker-compose.lucia.yml up -d
```

**Hitesh:**
```bash
sudo docker compose -f docker-compose.hitesh.yml up -d
```

### Step 6: Verify Hadoop services

Check running containers:

```bash
sudo docker ps
```

Check your Hadoop processes:

```bash
sudo docker exec YOUR_CONTAINER_NAME jps
```

Expected processes:

- DataNode
- NodeManager
- Jps

Lucia must also apply her hostname resolution fix after creating a new worker container:

```bash
sudo docker exec -u 0 hadoop-worker-lucia bash -c 'grep -q "127.0.1.1 lucia" /etc/hosts || echo "127.0.1.1 lucia" >> /etc/hosts'
```

### Step 7: Inform the project coordinator

Once your worker is running successfully, inform Anzar that your node is ready.

Do not assume the node is working just because its Docker container is running.

## 3. Best Practices – While Working on the Project

- Keep Tailscale and Docker running while participating in the cluster.
- Do not change your Tailscale IP or network configuration unnecessarily.
- Do not manually delete Hadoop data directories.
- Do not restart containers during active HDFS or YARN operations without informing the coordinator.
- Check Docker and Hadoop logs whenever an error occurs.
- Inform the coordinator immediately if your internet connection or Tailscale connection drops.
- Do not independently change replication settings or Hadoop XML configuration.
- Make sure your computer does not enter sleep mode during important cluster operations.
- Avoid running unnecessary Docker containers because they consume RAM and CPU resources.

Useful troubleshooting commands:

```bash
tailscale status
```

```bash
sudo docker ps -a
```

```bash
sudo docker logs --tail=100 YOUR_CONTAINER_NAME
```

```bash
sudo docker exec YOUR_CONTAINER_NAME jps
```

## 4. Best Practices – Ending the Project Session

Before shutting down Ubuntu, follow these steps.

### Step 1: Inform the project coordinator

Inform Anzar before stopping your worker, especially if the cluster is being used by other team members.

### Step 2: Stop your Hadoop worker

Navigate to the project directory:

```bash
cd ~/hadoop-cluster
```

Use your assigned configuration file.

**Utkarsh:**
```bash
sudo docker compose -f docker-compose.utkarsh.yml stop
```

**Lucia:**
```bash
sudo docker compose -f docker-compose.lucia.yml stop
```

**Hitesh:**
```bash
sudo docker compose -f docker-compose.hitesh.yml stop
```

### Step 3: Verify the worker has stopped

```bash
sudo docker ps
```

Your Hadoop worker should no longer appear in the running containers list.

### Step 4: Stop Docker (optional)

Only stop Docker if you have finished using all Docker services on your computer.

```bash
sudo systemctl stop docker
```

Do not stop Docker if other applications or services on your machine still need it.

### Step 5: Disconnect Tailscale

```bash
sudo tailscale down
```

### Step 6: Shut down Ubuntu

```bash
sudo shutdown now
```

Your stopped Hadoop container and its persistent data will remain available for your next session.

## 5. Important Commands – NEVER RUN WITHOUT AUTHORIZATION

The following commands can cause serious problems if used incorrectly.

**Never run:**

```bash
sudo docker compose down
```

```bash
sudo docker system prune -a
```

```bash
sudo docker volume prune
```

```bash
hdfs namenode -format
```

```bash
sudo rm -rf ~/hadoop-cluster/data
```

These commands can remove containers, images, stored data, Docker volumes or Hadoop metadata.

Never format the NameNode after the cluster has been initialized unless explicitly instructed by the project coordinator.

## 6. Data Protection and Cluster Reliability

- Never delete or manually modify HDFS data.
- Always use HDFS commands for uploading, downloading and managing distributed files.
- Do not delete Docker volumes containing Hadoop data.
- Keep existing container configurations unchanged.
- Report unexpected DataNode or NodeManager failures immediately.
- Coordinate shutdowns to avoid interrupting active distributed operations.
- Verify HDFS replication and worker availability during cluster testing.

## 7. Team Communication

Every member is responsible for communicating their node status.

Inform the project coordinator when:

1. Your computer is online and Tailscale is connected.
2. Your Hadoop worker has started successfully.
3. Your DataNode or NodeManager encounters an error.
4. You need to restart or shut down your worker.
5. Your computer will be unavailable for an extended period.

## 8. Final Checklist

### Before starting work

- [ ] Ubuntu is running.
- [ ] Internet connection is available.
- [ ] Tailscale is connected.
- [ ] Master is reachable.
- [ ] Docker is running.
- [ ] Correct Hadoop worker container is running.
- [ ] DataNode and NodeManager are visible in JPS.
- [ ] Project coordinator has been informed.

### Before ending work

- [ ] Project coordinator has been informed.
- [ ] Hadoop worker has been stopped safely.
- [ ] No important operations are running on the worker.
- [ ] Docker has been stopped only if no other services need it.
- [ ] Tailscale has been disconnected.
- [ ] Ubuntu has been shut down safely.

---

**Project Coordinator:** Anzar

**Project:** Distributed Hadoop Cluster

**Master Tailscale IP:** 100.81.223.106

**Docker Image:** malikanzar/hadoop-cluster:3.5.0

**Purpose:** Maintain cluster stability, protect distributed data, and ensure consistent operating procedures across all team members.

**Remember:** Never sacrifice cluster data or configuration just to fix a temporary problem. Contact the project coordinator first.
