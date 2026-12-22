# NEXCAMP — AI-Driven Campus Intelligence System

Built exclusively for **Dr. Panjabrao Deshmukh Polytechnic, Amravati** (`CO` · `CR` · `ENTC`, DTE Code `1007`).

## What Is Included (Full-Stack Capstone)

- **Frontend (`src/`):** React 18 + TypeScript + Vite + Tailwind CSS + Framer Motion animated portal & landing showcase.
- **Backend (`backend/`):** FastAPI + SQLAlchemy + SQLite (`nexcamp_pdp.db`, auto-seeded on first run) + JWT Authentication & RBAC.
- **AI & ML Engine (`backend/app/ai_engine.py`):**
  1. **Role-Scoped Campus Copilot** (grounded strictly in your role & department permissions using Gemini 4 Hydrogen)
  2. **Multimodal Maintenance Auto-Triage** (text + optional equipment photo → category, priority, root-cause fix checklist)
  3. **Predictive Campus Radar** (Campus Health Index `0–100`, Equipment Breakdown Risk Forecast, MSBTE `<75%` Attendance Early-Warning)
  4. **AI Smart Slot Recommender** (clash-free lab & seminar hall ranking)
  5. **AI Circular & Notice Studio** (bullet points → official circular + 1-click publish)
  6. **AI Diploma Viva & Study Helper** (MSBTE-aligned practical viva Q&As & study plans)

---

## Quick Setup (You or Your Friend)

### 1. Add Your Gemini API Key (Only Config Step!)
Open `backend/.env` and paste your key from [Google AI Studio](https://aistudio.google.com/apikey):
```env
GEMINI_API_KEY=your_actual_key_here
```
*(Even without a key, NEXCAMP runs cleanly in `local_smart_fallback` mode so nothing crashes—pasting the key upgrades every AI feature to live Gemini 4 Hydrogen!)*

### 2. Install Dependencies
**Backend (Python 3.10+):**
```bash
python -m venv backend/.venv
# Windows PowerShell:
.\backend\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```
**Frontend (Node.js 18+):**
```bash
npm install
```

### 3. Run Both Servers
**Option A — One-command Windows launcher:**
```powershell
.\start-nexcamp.ps1
```
**Option B — Two terminals:**
- Terminal 1 (Backend):
  ```bash
  cd backend
  uvicorn app.main:app --reload --port 8000
  ```
- Terminal 2 (Frontend):
  ```bash
  npm run dev
  ```
Open `http://localhost:5173` and click **Launch Portal** (1-click demo accounts are built into `/login` with password `nexcamp123`).
