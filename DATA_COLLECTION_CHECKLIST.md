# NEXCAMP — Real Data Collection Checklist
**Dr. Panjabrao Deshmukh Polytechnic, Amravati** (`DTE Code: 1007` · `CO` · `CR` · `ENTC`)

All current placeholder/dummy data lives in **two clean, editable files**:
- **Backend (Database Seed, Staff, Labs, Timetables, Notices, Tickets):** [`backend/app/campus_data.py`](backend/app/campus_data.py)
- **Frontend (Branding, Hero, Departments, Campus Zones):** [`src/data/campus.ts`](src/data/campus.ts)

> **Zero Dummy Students Policy:** You do **NOT** need to collect or type all student accounts upfront. Students are added **automatically** when they register via `/register` and get verified by their Department HOD. (Optionally, you can upload an official Enrollment Roster CSV later inside **Data Import / Export** if you want automatic enrollment matching.)

Use this checklist as you collect official data from the college office and each department:

---

## 1. College Identity & Branding (`src/data/campus.ts` & `backend/app/campus_data.py`)
- [ ] **Official college logo PNG** (transparent/crisp square logo) → save to `public/college-logo.png` and set `logoPath: '/college-logo.png'` in `src/data/campus.ts`
- [ ] **Exact MSBTE Institute Code** & **DTE Code** (confirm `1007`)
- [ ] **Official affiliation & accreditation line** (e.g., MSBTE Affiliated · AICTE Approved · DTE Maharashtra)
- [ ] **Official campus postal address**, **office phone**, **principal office email**, and **website URL**
- [ ] **Current Academic Year & Active Term** (e.g., `2026-2027`, Odd / Even Semester)
- [ ] **Minimum attendance rule** (default `75%` — confirm if different for theory vs. practical)

---

## 2. Leadership, HODs & Faculty (`backend/app/campus_data.py` → `DUMMY_MANAGEMENT`, `DUMMY_HODS`, `DUMMY_FACULTY`)
> Collect in a simple Excel/Sheet first, then paste into `campus_data.py` (or create real accounts directly in **User Management** after setup).

- [ ] **Principal / Management**
  - Full name with honorific, official email, employee ID, phone number
- [ ] **Head of Department (HOD) — for each branch (`CO`, `CR`, `ENTC`)**
  - Full name, official email, employee ID, phone number
- [ ] **Faculty / Lecturers — per department (`CO`, `CR`, `ENTC`)**
  - Full name, official email, employee ID, phone number, primary subjects/labs handled
- [ ] **Lab Assistants / Technicians / Estate Support** (`DUMMY_TECHNICIAN_CONTACTS`)
  - Name, designation, department/labs assigned, contact number, email, duty hours

---

## 3. Departments, Labs, Halls & Equipment (`backend/app/campus_data.py` → `CAMPUS_RESOURCES` & `src/data/campus.ts`)
For **every** computer lab, testing lab, electronics workbench, classroom, seminar hall, and workshop:
- [ ] **Short room/lab code** (e.g., `CO-LAB-1`, `CR-MTL-1`, `EN-LAB-1`)
- [ ] **Official name** & **building / floor location**
- [ ] **Seating / batch capacity**
- [ ] **Key equipment list**: equipment name, quantity, serial/asset tag prefix, current condition (`good` / `fair` / `needs_repair` / `offline`), last maintenance/calibration date
- [ ] **Key specs** (e.g., PC count, RAM/OS, projector status, DSO count, CTM capacity, Total Station kits)
- [ ] *(Optional)* Exact **official photos** of each block/lab if you want real campus photography on the portal

---

## 4. Academic Structure & Timetables (`backend/app/campus_data.py` → `SUBJECTS` & `TIMETABLE_SLOTS`)
For each active semester (`1–6`) in **`CO`, `CR`, `ENTC`**:
- [ ] **MSBTE Scheme** (confirm `K-Scheme` or `I-Scheme`)
- [ ] **Subject code**, **official subject name**, **lecture type** (`Theory` / `Practical` / `Both`), **credits**, and **assigned faculty**
- [ ] **Master Timetable (Mon–Sat)**: day of week, exact period timings, subject code, `Lecture` vs `Practical`, batch (if split), room/lab code
- [ ] **Key academic dates**: semester start/end, Class Test 1 & 2, practical/term-work submission dates, MSBTE theory/practical exam windows

---

## 5. Official Notices, Policies & Maintenance Rules (`SAMPLE_ANNOUNCEMENTS`)
- [ ] **3–5 real recent circulars** (exam/submission notices, attendance reminders, workshop/seminar announcements) so the notice board looks authentic
- [ ] **Optional Marathi / Hindi translations check** (NEXCAMP AI translates notices automatically; have a faculty member review wording before formal circulation)
- [ ] **Maintenance escalation policy**: which issues escalate to HOD vs. Principal (e.g., electrical safety, calibration overdue, projector down before exams)
- [ ] **Student registration policy**: enrollment number format (e.g., `241007CO019`) and whether to turn ON `require_roster_match` (`true` requires uploading an enrollment CSV first)

---

## 6. Deployment & AI Configuration (`backend/.env`)
- [ ] Paste your live Google Gemini API key into `GEMINI_API_KEY=` inside `backend/.env` (never share or commit `.env`!)
- [ ] Before final college deployment:
  - Set `APP_ENV=production`, `ALLOW_DEMO_SEED=false`
  - Change `JWT_SECRET` to a strong random secret
  - Run `python backend/setup_management.py` (or visit `/setup`) to create the real Principal account
  - Test one real student self-registration → HOD approval → attendance mark → maintenance ticket with photo → Marathi notice translation!
