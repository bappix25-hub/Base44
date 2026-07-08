# SolAnalytics Pro 🚀

Solana DEX coin tracking and trading win-rate analyzer with Telegram signal collection and Maestro bot integration.

## Quick Start (Termux / Linux)

```bash
# One-time setup
pkg install python git   # Termux
# or: sudo apt install python3 git  # Linux/Mac

git clone https://github.com/bappix25-hub/Base44.git
cd Base44
pip install telethon requests

# Configure (copy your credentials from the app Settings page)
cp telethon_collector.py.example telethon_collector.py
# Edit the API_ID, API_HASH, PHONE, APP_API_KEY, APP_ID fields

# Run (every time)
bash run.sh
```

## Features
- 📡 Auto-collects Solana contract addresses from Telegram channels
- 🔍 Fetches DexScreener data and checks against filter presets
- 🤖 Auto-forwards matching tokens to Maestro bot for trading
- 📊 Master Filter auto-calibrates from pumped coin statistics
- 🏆 Win rate tracking with 72-hour ATH monitoring

## Setup
1. Get Telegram API credentials from https://my.telegram.org/apps
2. Open the app → **Settings** page → fill in credentials → Copy Script
3. Paste the script into `telethon_collector.py`
4. Add your Telegram channel IDs in the app → **Telegram Signals → Sources**
5. Run: `bash run.sh`

## Architecture
- **Frontend**: React + Tailwind CSS (Base44 platform)
- **Database**: Base44 entities (Token, FilterPreset, FilterMatch, TelegramSignal, TelegramSource)
- **Signal Collector**: Python + Telethon (runs locally or on VPS/Termux)
