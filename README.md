# StudyMate AI

**An Adaptive Study Planner and Course Material Assistant for University Students**

CSE 4104 – Software Development III | Northern University of Business and Technology, Khulna

> ---**Status:** Week 5 – UI/UX design and development planning completed (wireframes for 11 screens, user flow, development roadmap, team task distribution and technology setup). Development starts in Week 6 with the database schema, authentication and core APIs.

## Team Information

| Field | Details |
|---|---|
| Team Name | CSE4104-7G-T05 |
| Section | 7G |
| Team Leader | Md. Samir Ishrak Nafi |
| Course Teacher | Md. Riaz Mahmud, Assistant Professor, Dept. of CSE |

| Student ID | Name | Role |
|---|---|---|
| 11230321442 | Md. Samir Ishrak Nafi | Team Leader and AI Integration Lead |
| 11230321502 | Marshia Hafsa | Database Manager |
| 11230321487 | Zakia Jesmine Jerin | Frontend Developer |
| 11230321493 | Biplobi Akter Sheme | Backend Developer |

---

## Project Description

University students study several courses at once, each with its own chapters, deadlines and exam date. Most plan by hand, and the plan breaks as soon as they miss a few sessions. Turning long course PDFs into something that can be revised also takes a lot of time.

**StudyMate AI** is a web application that:

- builds a personalised daily and weekly study plan from the student's subjects, exam dates, difficulty levels and available hours;
- re-plans automatically when tasks are missed or quiz results show weak topics;
- uses AI to summarise the student's own course PDFs and generate practice quizzes from them.

Every AI feature works only on the student's own stored data and document text, asks the model for structured JSON, and validates the result in the backend before saving it.

---

## Objectives

1. Generate personalised daily and weekly study schedules from subjects, exam dates, difficulty levels and available study hours.
2. Adapt the schedule automatically when tasks are missed or quiz results show weak topics, without overloading any single day.
3. Summarise uploaded course PDFs and extract key points with page references.
4. Generate quizzes from the student's own material and use the results to detect weak topics.
5. Improve study consistency with a dashboard showing progress, study streak and exam countdown.
6. Deliver a complete, tested, deployed and documented system.

---

## Features

**Core features**

1. Authentication and profile (JWT, password hashing, study preferences)
2. Subject, chapter/topic and exam management with difficulty, priority and exam countdown
3. AI study schedule generator (daily and weekly plan, editable by the student)
4. Adaptive re-scheduling for missed tasks and weak topics
5. PDF upload with AI summary and key points (with page references where possible)
6. AI quiz generator, automatic scoring and weak topic detection
7. Dashboard with progress charts, study streak and exam countdown

**Optional stretch goals** (only if the core features are stable)

- Ask-Your-PDF chatbot with page references
- Flashcards generated from uploaded material
- Bangla language support for AI summaries and explanations
- Admin panel with usage statistics

---

## Technology Stack

| Layer | Technology |
|---|---|
| Frontend | React.js, Tailwind CSS, Recharts |
| Backend | Node.js, Express.js (REST APIs, JWT, bcrypt, pdf-parse) |
| Database | PostgreSQL (Supabase) |
| AI Integration | Gemini API (OpenAI API as an alternative) |
| Deployment | Vercel (frontend), Render (backend), Supabase (database) |
| Tools | GitHub, Figma, Postman, draw.io, dbdiagram.io |

---

## Repository Structure

```
cse4104-7g-t05-studymate-ai/
├── frontend/     # React application
├── backend/      # Express API, authentication, AI integration
│   └── .env.example
├── database/     # Schema and migration files
├── docs/         # Project documents
│   ├── CSE4104-7G-T05_Proposal.pdf
│   ├── CSE4104-7G-T05_SRS.pdf
│   └── CSE4104-7G-T05_SystemDesign.pdf
├── diagrams/     # Diagram files
│   ├── CSE4104-7G-T05_ArchitectureDiagram.pdf
│   ├── CSE4104-7G-T05_ERDiagram.pdf
│   ├── CSE4104-7G-T05_UseCaseDiagram.pdf
│   └── CSE4104-7G-T05_ActivityDiagram.pdf
├── .gitignore
└── README.md
```

## Documentation

| Document | File |
|---|---|
| Project proposal (Week 2) | `docs/CSE4104-7G-T05_Proposal.pdf` |
| Software Requirement Specification (Week 3) | `docs/CSE4104-7G-T05_SRS.pdf` |
| System design and architecture (Week 4) | `docs/CSE4104-7G-T05_SystemDesign.pdf` |
| System architecture diagram | `diagrams/CSE4104-7G-T05_ArchitectureDiagram.pdf` |
| ER diagram (13 tables) | `diagrams/CSE4104-7G-T05_ERDiagram.pdf` |
| Use case diagram (updated) | `diagrams/CSE4104-7G-T05_UseCaseDiagram.pdf` |
| Activity diagrams (4 workflows) | `diagrams/CSE4104-7G-T05_ActivityDiagram.pdf` |

## System Design Summary

- **Architecture:** React frontend, Express backend (REST API with JWT), PostgreSQL database with file storage on Supabase, and the Gemini API called only from the backend.
- **Database:** 13 tables for users, subjects, topics, exams, study plans and tasks, documents and pages, summaries, quizzes, questions, attempts and answers.
- **API:** 44 planned endpoints in nine groups (authentication, profile, subjects and topics, exams, plans and tasks, documents, quizzes and analytics, dashboard, admin).
- **AI workflow:** the backend builds a prompt from stored data, the Gemini API returns structured JSON, and the backend validates it before saving.

## Branches

`main` (stable) · `development` · `frontend` · `backend` · `ai-integration`


## UI/UX Design (Week 05)

Figma: https://www.figma.com/design/bAEJH75taCjUPT2wwIBIYN/CSE4104-7G-T05-StudyMate-AI.?node-id=0-1&t=ZFfYHbuJ3uU62Kpf-1

Design document: `design/CSE4104-7G-T05_UIDesign.pdf`

## Development Plan

| Week | Work | Responsible |
|---|---|---|
| 06 | Database schema, authentication, subjects, topics, exams APIs | Marshia, Biplobi |
| 07 | Frontend pages and API integration | Zakia |
| 08 | AI integration (plan, re-plan, summary, quiz) | Samir, Biplobi |
| 09 | Dashboard, weak topics, feature completion | All |
| 10 | Testing and debugging | All |
| 11 | Deployment (Vercel, Render, Supabase) | Biplobi, Samir |
| 12 | Final report, user manual, API documentation | All |
| 13 | Presentation and demo preparation | All |
| 14 | Final presentation and viva | All |


## Getting Started

1. Clone: `git clone https://github.com/samirnaf071-bot/cse4104-7g-t05-studymate-ai.git`
2. Backend: `cd backend`, `npm install`, copy `.env.example` to `.env` and fill the values, `npm run dev`
3. Frontend: `cd frontend`, `npm install`, `npm run dev`
4. Database: run `database/schema.sql` in the Supabase SQL editor

Environment variables (never commit `.env`): `DATABASE_URL`, `JWT_SECRET`, `GEMINI_API_KEY`, `GEMINI_MODEL`, `FRONTEND_ORIGIN`

Copy `backend/.env.example` to `backend/.env` and fill in your own values. Never commit real keys.

---

*Developed as the semester project for CSE 4104 – Software Development III.*
