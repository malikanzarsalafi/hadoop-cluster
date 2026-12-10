# Hadoop Cluster – Daily Commands

## 1. Starting Work

### Anzar (Master)

```bash
sudo systemctl start tailscaled
sudo systemctl start docker

cd ~/hadoop-cluster

sudo docker compose up -d

sudo docker exec hadoop-master jps
```

### Utkarsh (Worker)

```bash
sudo systemctl start tailscaled
sudo systemctl start docker

cd ~/hadoop-cluster

sudo docker compose -f docker-compose.utkarsh.yml up -d

sudo docker exec hadoop-worker-utkarsh jps
```

### Lucia (Worker)

```bash
sudo systemctl start tailscaled
sudo systemctl start docker

cd ~/hadoop-cluster

sudo docker compose -f docker-compose.lucia.yml up -d

sudo docker exec -u 0 hadoop-worker-lucia bash -c 'grep -q "127.0.1.1 lucia" /etc/hosts || echo "127.0.1.1 lucia" >> /etc/hosts'

sudo docker exec hadoop-worker-lucia jps
```

### Hitesh (Worker)

```bash
sudo systemctl start tailscaled
sudo systemctl start docker

cd ~/hadoop-cluster

sudo docker compose -f docker-compose.hitesh.yml up -d

sudo docker exec hadoop-worker-hitesh jps
```

## 2. Ending Work (Return Later)

### Anzar (Master)

```bash
cd ~/hadoop-cluster

sudo docker compose stop

sudo systemctl stop docker

sudo tailscale down

sudo shutdown now
```

### Utkarsh (Worker)

```bash
cd ~/hadoop-cluster

sudo docker compose -f docker-compose.utkarsh.yml stop

sudo systemctl stop docker

sudo tailscale down

sudo shutdown now
```

### Lucia (Worker)

```bash
cd ~/hadoop-cluster

sudo docker compose -f docker-compose.lucia.yml stop

sudo systemctl stop docker

sudo tailscale down

sudo shutdown now
```

### Hitesh (Worker)

```bash
cd ~/hadoop-cluster

sudo docker compose -f docker-compose.hitesh.yml stop

sudo systemctl stop docker

sudo tailscale down

sudo shutdown now
```

## Important

- Never use `docker compose down` for normal shutdown.
- Never delete Docker volumes or Hadoop data.
- Stop Docker only if no other applications need it.
- Anzar must coordinate master shutdown with the team.
