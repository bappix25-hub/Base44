#!/bin/bash
# SolAnalytics Pro - One-command runner
echo "==================================="
echo "  SolAnalytics Pro - Auto Setup"
echo "==================================="
echo "[1/3] Pulling latest updates..."
git pull origin main 2>/dev/null || git pull origin master 2>/dev/null
echo "[2/3] Installing dependencies..."
pip install -q telethon requests --upgrade
echo "[3/3] Starting collector..."
echo "==================================="
python telethon_collector.py
