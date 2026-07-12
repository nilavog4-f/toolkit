# Multi Tool — Kali Linux Edition

```
   __  ___     ____  _   ______          __
  /  |/  /_ __/ / /_(_) /_  __/__  ___  / /
 / /|_/ / // / / __/ /   / / / _ \/ _ \/ /
/_/  /_/\_,_/_/\__/_/   /_/  \___/\___/_/
```

A combined OSINT toolkit with three tools in one launcher.

---

## Tools

| # | Tool | Description |
|---|------|-------------|
| 1 | **OSINT Framework** | Username, email, IP, breach intel · 50+ platforms · AI analysis |
| 2 | **Phone Intel** | Carrier lookup, reverse lookup, social hits, VoIP detection, AI report |
| 3 | **Password Checker** | Personal-detail attack simulator — 100% local, nothing sent anywhere |

---

## Usage

```bash
git clone https://github.com/YOUR_USERNAME/YOUR_REPO.git
cd YOUR_REPO
bash run.sh
```

The launcher:
- Checks for Python 3 and pip
- Auto-installs all dependencies (`requests`, `rich`, `pyfiglet`, `ddgs`)
- Shows the tool menu
- Returns to the menu after each tool exits

---

## Requirements

- Python 3.8+
- pip3
- Tested on Kali Linux (also works on any Debian/Ubuntu-based distro)

Dependencies are installed automatically on first run. To install manually:

```bash
pip3 install -r requirements.txt --break-system-packages
```

---

## AI Analysis (OSINT + Phone tools)

Both the OSINT and Phone tools support AI-powered threat reports via [OpenRouter](https://openrouter.ai).

`osint_config.json` is included in this repo — AI analysis is enabled out of the box.
The model is set to `openai/gpt-4o-mini`.

To swap the key or model, edit `osint_config.json`:

```json
{
  "api_key": "YOUR_OPENROUTER_KEY",
  "model": "openai/gpt-4o-mini"
}
```

---

## Files

```
.
├── run.sh               ← Main launcher (start here)
├── osint2.py            ← OSINT Framework
├── phone2.py            ← Phone Intel
├── password_guesser.py  ← Password Checker
├── requirements.txt     ← Python dependencies
└── README.md
```

---

by @lfw.k4rma_ — FOR AUTHORIZED USE ONLY
