# Prep404 — Failure Not Found

> **Aethermind 2026 National Innovation Challenge** · **Team Parasites (`AM26-0067`)**
> Category: **2.6 Education (Edtech)** · UN SDG Alignment: **SDG Target 4.3**

**Prep404** is a university-exact mock examination and **Bhaiya AI** mentorship platform built for Bangladeshi admission candidates across **8 selective private universities** (`BRACU`, `NSU`, `EWU`, `AUST`, `IUB`, `AIUB`, `UIU`, `UAP`)—serving HSC batches, gap-year applicants, and O/A-Level candidates with `0.00` negative-marking fidelity, KaTeX math rendering, and step-by-step bilingual guidance.

---

## Round 1 Scope (Frontend-Only Prototype)

Per **Aethermind 2026 Official Rulebook (Sections 3.2 & 5.3)**, this repository hosts the **Round 1 Frontend-Only UI Mockup & Project Baseline** using local in-memory sample data (no backend or external API calls):

1. **Auth & Academic Profiling:** Curriculum medium selector, institution lookup, and multi-university target setup.
2. **Dashboard Command Center:** Study streak tracker, Diamond League XP, target admission countdowns, and subject mastery bars.
3. **Gamified Admission Hiking Roadmap:** Sinusoidal S-curve milestone trail with 30/60/90-day sprint tracks.
4. **Blueprint Exam Runner & Question Bank:** KaTeX-typeset MCQs mirroring faculty section layouts and `0.00` / `-0.25` marking rules.
5. **Bhaiya AI (Hint-First Mentor):** Progressive step-by-step hints in Bangla, Banglish, or English—never spoiling raw answers upfront.
6. **FSRS Mistake Vault, 1v1 PvP & Printable A4 QR OMR:** Deficit-ranked topic drills, 1v1 speed sprints, national leaderboard, and OMR sheet simulator.

---

## Planned 10-Day Build Architecture (Dec 11 – Dec 20, 2026)

Active backend, database, and AI engine development will take place during the official **December 11 (12:00 PM) – December 20 (11:59 PM), 2026** build window (`≥ 8/10` commit days per coding team member):

- **Client:** Flutter Web / PWA & Mobile (`go_router`, `flutter_riverpod`, `flutter_math_fork`, offline draft queue, A4 QR OMR pack generator)
- **API & Real-Time Layer:** Fastify API Gateway (Zod validation, JWT auth, idempotent scoring, WebSocket 1v1 PvP)
- **AI & Spaced Repetition:** Bhaiya AI Router (Bangla/Banglish/English detection, Ollama GPU node + cloud overflow + written-solution fallback) & FSRS Mistake Vault Engine
- **Persistence & Caching:** PostgreSQL (RLS) + Redis (ZSET daily leaderboards)

---

## UN SDG Target 4.3 Alignment

Prep404 directly advances **UN SDG Target 4.3** (*equal access to affordable quality technical, vocational, and tertiary education*) by replacing ৳3,000–৳30,000 Dhaka-locked coaching with accessible blueprint-exact preparation (৳0 Free Diagnostic / ৳399 Monthly / ৳1,499 Pro Season Pass), helping outside-Dhaka and female aspirants qualify for up to **100% merit tuition waivers**.

---

## Running Locally

```bash
flutter pub get
flutter run -d chrome
```

To generate a release web bundle:

```bash
flutter build web --release
```

---

## AI & Third-Party Tools Disclosure (Rulebook Section 7.2)

In accordance with **Aethermind 2026 Official Rulebook Section 7.2**, all third-party libraries, frameworks, and AI tools used in this repository are disclosed below:

- **Framework & Core Libraries:** Flutter, Dart, `go_router`, `flutter_riverpod`, `flutter_math_fork`, `google_fonts`, `flutter_animate`, `flutter_staggered_animations`, `confetti`, `shimmer`, `animations`, `rive`, `lottie`, `pdf`, `printing`, `shared_preferences`, `url_launcher`, `uuid`, `sensors_plus`, `http`, `web_socket_channel`
- **AI Coding & Design Assistance:** AI pair-programming assistants (Gemini) were used to help scaffold UI components, structure the local sample data layer for the Round 1 prototype, and draft documentation. No external live AI APIs are called in this Round 1 frontend prototype.

---

## Team Parasites (`AM26-0067`)

| Name | Role | University |
| :--- | :--- | :--- |
| **Md Rakibul Hasan** | Team Leader | East West University |
| **Majedul Islam Refat** | Member | East West University |
| **Md Naseh Areeb** | Member | East West University |
| **Refat Islam Prome** | Member | Khulna University |

---

## License

This project is open-source and licensed under the [MIT License](./LICENSE) (per **Section 7.1**).
