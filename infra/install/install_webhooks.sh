#!/bin/bash
echo "Installing Webhook Crown..."

sudo cp infra/systemd/webhooks.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable webhooks.service

echo "Webhook Crown installed."
