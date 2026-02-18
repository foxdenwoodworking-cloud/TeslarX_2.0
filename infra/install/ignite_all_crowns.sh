#!/usr/bin/env bash

echo "========================================"
echo "     TESLARX_2.0 — CROWN IGNITION"
echo "========================================"

log() {
    echo "[IGNITE] $1"
}

wait_for() {
    SERVICE=$1
    log "Waiting for $SERVICE to become active..."
    until systemctl is-active --quiet "$SERVICE"; do
        sleep 1
    done
    log "$SERVICE is active."
}

# -----------------------------------------
# 1. ORCHESTRATOR CROWN
# -----------------------------------------
log "Starting Orchestrator Crown..."
sudo systemctl start teslar.service
wait_for teslar.service

# -----------------------------------------
# 2. WORKER CROWN
# -----------------------------------------
log "Starting Worker Crown..."
sudo systemctl start txm-worker.service
wait_for txm-worker.service

# -----------------------------------------
# 3. DRONE CROWN
# -----------------------------------------
log "Starting Drone Crown..."
sudo systemctl start txm-drone.service
wait_for txm-drone.service

# -----------------------------------------
# 4. SCOUT CROWN
# -----------------------------------------
log "Starting Scout Crown..."
sudo systemctl start txm-scout.service
wait_for txm-scout.service

# -----------------------------------------
# 5. GITPULL CROWN
# -----------------------------------------
log "Starting GitPull Crown..."
sudo systemctl start txm-gitpull.service
wait_for txm-gitpull.service

# -----------------------------------------
# 6. WEBHOOKS CROWN
# -----------------------------------------
log "Starting Webhooks Crown..."
sudo systemctl start webhooks.service
wait_for webhooks.service

# -----------------------------------------
# 7. REVENUE CROWN
# -----------------------------------------
log "Starting Revenue Crown..."
sudo systemctl start revenue.service
wait_for revenue.service

# -----------------------------------------
# 8. SENTINELXL CROWN
# -----------------------------------------
log "Starting SentinelXL Crown..."
sudo systemctl start sentinelxl.service
wait_for sentinelxl.service

echo "========================================"
echo "   ALL CROWNS IGNITED — SYSTEM ONLINE"
echo "========================================"
