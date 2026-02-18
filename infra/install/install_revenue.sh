#!/bin/bash
echo "Installing Revenue Crown..."

sudo cp infra/systemd/revenue.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable revenue.service

echo "Revenue Crown installed."

