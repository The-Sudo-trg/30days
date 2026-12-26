# Jadav's 30-Day CTO + Rust Cybersecurity Execution Plan

**Start:** 27 December 2026  
**End:** 25 January 2027  
**Duration:** 30 days  
**Primary objective:** Build a credible foundation in Rust security engineering and technical leadership through one finished, documented, tested defensive-security project.

> This is a 30-day execution sprint, not a promise that you will become an expert or CTO in a month. The goal is measurable evidence: code you understand, tests that pass, security decisions you can defend, and a public engineering record.

---

## 0. The rules of this sprint

1. **One primary project only.** No new startup, app, framework, terminal redesign, or unrelated course during these 30 days.
2. **One main technical identity:** Rust security engineer in development. CTO skills are practised through architecture, documentation, trade-offs, reviews, and communication—not through claiming a title.
3. **Build before consuming.** Aim for at least 60% of technical time writing, testing, debugging, reviewing, or documenting.
4. **AI is a reviewer and tutor, not your substitute.** Before accepting generated code, explain it, test it, and identify its failure modes. Do not paste code you cannot defend.
5. **No fake progress.** A tutorial watched, prompt written, tool installed, or repository created is not a finished deliverable.
6. **Daily Git evidence.** Make a meaningful commit when work is ready. Never make empty commits to maintain a streak.
7. **Sleep 7.5–9 hours.** Do not imitate extreme work-hour stories. Consistency beats exhaustion.
8. **Protect private information.** Never publish credentials, tokens, customer data, private vulnerability details, internal company code, or personal documents.
9. **Only authorised security work.** Test your own local application, intentionally vulnerable labs, or systems for which you have explicit written permission. No unauthorised scanning, exploitation, credential attacks, or data access.
10. **One weekly review.** Change the plan only when evidence justifies it, not because a new idea feels exciting.

### Definition of done for the 30 days

- [ ] One Rust defensive-security project works locally.
- [ ] Architecture and threat model are documented.
- [ ] Input validation, authentication/authorisation decisions, error handling, and logging are reviewed.
- [ ] Unit and integration tests pass.
- [ ] Formatting, linting, dependency checks, and CI run.
- [ ] A reproducible demo and setup guide exist.
- [ ] A release/tag or clear v1 milestone exists.
- [ ] Four weekly public progress updates are published.
- [ ] You can explain the system, its limitations, and its security trade-offs without AI.

---

## 1. The project: SentinelLog

Build a small **defensive security event and audit-log service in Rust**.

It is deliberately scoped. It is not an enterprise SIEM, not a commercial authentication platform, and not a claim of being production-certified.

### Core features

- Rust API using a modest web framework such as Axum.
- SQLite for a local, reproducible first version.
- Structured security-event schema.
- Strict request validation and size limits.
- Append-only application audit events.
- Hash-linked event records to make tampering detectable.
- Basic event search/filtering with bounded query parameters.
- Safe error responses that do not leak secrets or stack traces.
- Structured operational logs that do not record passwords, tokens, or sensitive payloads.
- Unit and integration tests.
- CI for formatting, linting, tests, and dependency review.
- Threat model, architecture decision records, and a clear limitations section.

**Important:** A hash chain can make certain modifications detectable; it does not make a database immutable, prevent deletion, prove who created an event, or replace external trusted storage, signatures, access controls, backups, and monitoring. State these limitations clearly.

### Suggested technology choices

Keep choices stable. Do not change stacks just because another framework is trending.

- Language: stable Rust toolchain.
- API: Axum.
- Async runtime: Tokio.
- Serialization: Serde.
- Storage: SQLite with SQLx or rusqlite (choose one; do not use both).
- Hashing: SHA-256 through a maintained Rust crate.
- Errors: `thiserror` or a consistent typed error approach.
- Tests: Rust unit/integration tests.
- Quality: `cargo fmt`, `cargo clippy`, `cargo test`.
- CI: GitHub Actions.
- Documentation: Markdown.

Choose the simplest dependencies that meet the requirement. Pin and review dependencies; do not blindly add crates.

### Repository structure target

```text
sentinellog/
├── Cargo.toml
├── Cargo.lock
├── README.md
├── LICENSE
├── SECURITY.md
├── docs/
│   ├── architecture.md
│   ├── threat-model.md
│   ├── decisions/
│   ├── test-plan.md
│   └── limitations.md
├── migrations/
├── src/
│   ├── main.rs
│   ├── config.rs
│   ├── error.rs
│   ├── routes/
│   ├── domain/
│   ├── storage/
│   └── services/
├── tests/
└── .github/
    └── workflows/
        └── ci.yml
```

Adapt this structure if the codebase stays clearer with fewer modules. Architecture is there to reduce complexity, not to decorate the repository.

---

## 2. Daily routine: morning to night

Use this as the default schedule every day. Move the clock times if necessary, but preserve the order and the protected focus blocks.

| Time | Activity | Rule |
|---|---|---|
| 06:30 | Wake, water, wash | No social media for first 30 minutes |
| 06:45–07:15 | Walk / exercise / mobility | Move every day |
| 07:15–07:45 | Shower and breakfast | No videos while eating |
| 07:45–08:00 | Plan the day | Write one must-finish outcome |
| 08:00–09:30 | Deep work 1: Rust | Phone away; one task |
| 09:30–09:45 | Break | Walk, no scrolling |
| 09:45–11:15 | Deep work 2: project | Build, test, or debug |
| 11:15–11:45 | Notes and recall | Explain what you learned from memory |
| 11:45–12:30 | Lunch / rest | Step away from screen |
| 12:30–13:30 | Security study | Read official docs / trusted material |
| 13:30–14:30 | Apply security learning | Add a test, review, or design change |
| 14:30–15:00 | Break / walk | Reset |
| 15:00–16:00 | Engineering practice | Debugging, tests, code review, or Linux |
| 16:00–16:30 | Communication | Update README, diagram, or technical notes |
| 16:30–17:30 | Exercise / personal errands | Keep life outside work |
| 17:30–18:30 | Dinner / family | Be present |
| 18:30–19:15 | Public proof / career | GitHub, LinkedIn, portfolio, or job research as assigned |
| 19:15–19:30 | Daily review | Update tracker honestly |
| 19:30–20:30 | Light reading / recreation | No new project planning |
| 20:30–21:00 | Prepare tomorrow | Write first task and close tabs |
| 21:00–22:00 | Wind down | Avoid intense work |
| 22:00 | Sleep | Protect recovery |

**Minimum viable day:** If life interrupts, do 45 minutes of project work, 15 minutes of Rust recall, one honest log entry, and sleep on time. Do not turn one disrupted day into a lost week.

---

## 3. The 30-day plan

Each day has a concrete output. Tick the boxes only when the work is actually done.

### Day 1 — 27 Dec: Reset and commitment

**Morning**
- [ ] Write a one-page statement: why Rust security engineering, why now, what you will stop doing.
- [ ] List all active projects and commitments.
- [ ] Put every nonessential new idea on a `30-day parking lot` list.

**Afternoon**
- [ ] Create the `sentinellog` GitHub repository.
- [ ] Install/check stable Rust, Cargo, Git, and editor tooling; do not customise the desktop.
- [ ] Record versions and verify `rustc --version` and `cargo --version`.

**Evening**
- [ ] Create `30-day-log.md`.
- [ ] Publish a short commitment post on LinkedIn (template in section 5).
- [ ] Record baseline: Rust confidence /10, security confidence /10, focus confidence /10.

**Deliverable:** repository, commitment, baseline, parking-lot list.

### Day 2 — 28 Dec: Rust fundamentals audit

**Morning**
- [ ] Review ownership, borrowing, references, slices, and lifetimes.
- [ ] Write small examples from memory.

**Afternoon**
- [ ] Practise `Result`, `Option`, `match`, error propagation with `?`.
- [ ] Write tests for edge cases.
- [ ] Explain ownership and error handling in your own words in `notes/rust-fundamentals.md`.

**Evening**
- [ ] Commit exercises.
- [ ] Record three concepts you still cannot explain clearly.

**Deliverable:** tested Rust fundamentals exercises and self-explanation.

### Day 3 — 29 Dec: Types, traits, and API boundaries

**Morning**
- [ ] Review structs, enums, traits, generics, and modules.
- [ ] Model a `SecurityEvent` with explicit types.

**Afternoon**
- [ ] Define event fields: ID, timestamp, event type, actor reference, source, severity, and safe metadata.
- [ ] Decide which fields must never contain secrets or raw credentials.
- [ ] Add validation tests for malformed and oversized inputs.

**Evening**
- [ ] Document the schema and assumptions.
- [ ] Commit.

**Deliverable:** typed event model and validation tests.

### Day 4 — 30 Dec: Async Rust and HTTP basics

**Morning**
- [ ] Learn the role of Tokio, async/await, and `Future`.
- [ ] Understand why blocking work inside async handlers is dangerous.

**Afternoon**
- [ ] Create a minimal Axum server.
- [ ] Add `GET /health`.
- [ ] Add graceful error handling and a test for the health endpoint.

**Evening**
- [ ] Write a short note: what is async, what is not, and where blocking work belongs.
- [ ] Commit.

**Deliverable:** minimal server with a tested health endpoint.

### Day 5 — 31 Dec: HTTP and security foundations

**Morning**
- [ ] Review HTTP methods, status codes, headers, content types, and request lifecycle.
- [ ] Study authentication vs authorisation.

**Afternoon**
- [ ] Define API contract for event ingestion and retrieval.
- [ ] Set request body size and query parameter limits.
- [ ] Decide how malformed JSON and unsupported content types are handled.

**Evening**
- [ ] Add `docs/architecture.md` draft.
- [ ] Write a weekly learning summary; do not make a grandiose New Year claim.

**Deliverable:** API contract and architecture draft.

### Day 6 — 1 Jan: Threat modelling

**Morning**
- [ ] Identify assets: event integrity, availability, operator access, database, configuration, secrets.
- [ ] Identify trust boundaries and entry points.

**Afternoon**
- [ ] Create a simple STRIDE-style threat table.
- [ ] Consider injection, denial of service, privilege abuse, log tampering, secret leakage, dependency compromise, and insecure configuration.
- [ ] For each threat, write impact, likelihood, mitigation, and residual risk.

**Evening**
- [ ] Publish a short technical learning post about threat modelling a small Rust service—no claim that the app is secure.
- [ ] Commit `docs/threat-model.md`.

**Deliverable:** first threat model.

### Day 7 — 2 Jan: Week 1 review

**Morning**
- [ ] Rebuild one Rust exercise without notes.
- [ ] Explain your API and threat model aloud in five minutes.

**Afternoon**
- [ ] Review every commit from Days 1–6.
- [ ] Fix the biggest gap; do not add features.
- [ ] Write a one-page weekly review.

**Evening**
- [ ] Score focus, learning, delivery, and health from 1–5.
- [ ] Plan Week 2 based on evidence.

**Deliverable:** Week 1 review and a working skeleton.

### Day 8 — 3 Jan: Project skeleton and configuration

**Morning**
- [ ] Create the final module layout only where needed.
- [ ] Add configuration parsing.

**Afternoon**
- [ ] Validate required configuration at startup.
- [ ] Fail safely when required settings are missing.
- [ ] Ensure secrets are not printed in debug output.

**Evening**
- [ ] Add setup instructions to README.
- [ ] Commit.

**Deliverable:** reproducible project startup and configuration.

### Day 9 — 4 Jan: Database design

**Morning**
- [ ] Design the event table and indexes.
- [ ] Decide timestamp representation and ID strategy.

**Afternoon**
- [ ] Add SQLite migration and storage layer.
- [ ] Test insert and read operations.
- [ ] Use parameterised queries; never build SQL by concatenating untrusted input.

**Evening**
- [ ] Document schema trade-offs and migration process.
- [ ] Commit.

**Deliverable:** migration and tested persistence.

### Day 10 — 5 Jan: Event ingestion

**Morning**
- [ ] Implement event creation service.
- [ ] Validate required fields and allowed event types.

**Afternoon**
- [ ] Add `POST /events`.
- [ ] Enforce payload limits and safe errors.
- [ ] Test valid, invalid, empty, and oversized requests.

**Evening**
- [ ] Record a short terminal demo for yourself.
- [ ] Commit.

**Deliverable:** tested event ingestion endpoint.

### Day 11 — 6 Jan: Safe logging and error handling

**Morning**
- [ ] Define error categories: validation, storage, configuration, internal.
- [ ] Map internal errors to safe external responses.

**Afternoon**
- [ ] Add structured logs.
- [ ] Review logs for tokens, passwords, raw payloads, and personal data.
- [ ] Add tests proving sensitive fields are not emitted.

**Evening**
- [ ] Write `docs/limitations.md` initial section.
- [ ] Commit.

**Deliverable:** safer error and logging behaviour.

### Day 12 — 7 Jan: Hash-linked audit records

**Morning**
- [ ] Study canonical serialization: why stable field ordering/encoding matters for hashes.
- [ ] Define exactly which fields are covered by the digest.

**Afternoon**
- [ ] Implement previous-hash + current-record digest linkage.
- [ ] Verify the chain on read/startup or through a dedicated verification command.
- [ ] Test altered content, broken links, missing predecessor, and empty chain.

**Evening**
- [ ] Document what the hash chain detects and what it does not.
- [ ] Commit.

**Deliverable:** tested tamper-evidence mechanism with honest limitations.

### Day 13 — 8 Jan: Retrieval and bounded queries

**Morning**
- [ ] Design event retrieval and filtering contract.
- [ ] Decide allowed filters and maximum page size.

**Afternoon**
- [ ] Add `GET /events` with bounded pagination.
- [ ] Prevent unbounded result sets and invalid sort fields.
- [ ] Test boundary values and malformed query parameters.

**Evening**
- [ ] Update API documentation.
- [ ] Commit.

**Deliverable:** bounded, tested event retrieval.

### Day 14 — 9 Jan: Week 2 review

**Morning**
- [ ] Run all tests from a clean checkout.
- [ ] Review all endpoints as an attacker would, but only locally.

**Afternoon**
- [ ] Fix the three most important defects.
- [ ] Draw a simple architecture diagram.
- [ ] Write Week 2 review.

**Evening**
- [ ] Publish Week 2 progress: what works, what failed, what remains.
- [ ] Do not claim production readiness.

**Deliverable:** working vertical slice and honest progress report.

### Day 15 — 10 Jan: Authentication design decision

**Morning**
- [ ] Decide whether authentication is necessary for this local demo.
- [ ] If included, define a minimal operator authentication model; do not invent a custom cryptographic protocol.

**Afternoon**
- [ ] Document identity, credential storage, session/token lifetime, revocation, and authorisation boundaries.
- [ ] Prefer well-reviewed, maintained libraries and established standards.
- [ ] If authentication scope threatens completion, explicitly defer it and restrict the service to localhost.

**Evening**
- [ ] Create an architecture decision record explaining the choice.
- [ ] Commit.

**Deliverable:** explicit, defensible authentication scope decision.

### Day 16 — 11 Jan: Authorisation and least privilege

**Morning**
- [ ] Define who may ingest, read, verify, and administer events.
- [ ] Write a simple permission matrix.

**Afternoon**
- [ ] Implement the smallest justified authorisation layer, or document why the local-only demo does not expose privileged operations.
- [ ] Test denied access and default-deny behaviour.

**Evening**
- [ ] Document trust assumptions and residual risks.
- [ ] Commit.

**Deliverable:** permission model and negative tests.

### Day 17 — 12 Jan: Abuse resistance

**Morning**
- [ ] Identify resource-exhaustion paths.
- [ ] Review body sizes, pagination, database work, and expensive operations.

**Afternoon**
- [ ] Add reasonable request limits and timeouts where appropriate.
- [ ] Test oversized payloads, invalid filters, and repeated malformed requests locally.
- [ ] Avoid running tests against public systems.

**Evening**
- [ ] Record test method and results.
- [ ] Commit.

**Deliverable:** documented abuse-resistance controls.

### Day 18 — 13 Jan: Dependency and supply-chain review

**Morning**
- [ ] Inspect `Cargo.toml` and `Cargo.lock`.
- [ ] Remove unused dependencies.

**Afternoon**
- [ ] Run available dependency audit tooling.
- [ ] Review crate maintenance, licence, features, and transitive dependencies.
- [ ] Record unresolved advisories; do not hide or blindly suppress them.

**Evening**
- [ ] Add dependency review notes to `SECURITY.md`.
- [ ] Commit.

**Deliverable:** dependency inventory and review record.

### Day 19 — 14 Jan: Test quality

**Morning**
- [ ] Review test naming and coverage of critical behaviour.
- [ ] Identify untested security assumptions.

**Afternoon**
- [ ] Add negative tests, boundary tests, and integration tests.
- [ ] Test hash-chain verification after database changes.
- [ ] Test restart and persistence behaviour.

**Evening**
- [ ] Write `docs/test-plan.md`.
- [ ] Commit.

**Deliverable:** meaningful test suite, not just a high coverage percentage.

### Day 20 — 15 Jan: Fuzz/property testing introduction

**Morning**
- [ ] Learn the difference between unit tests, property tests, and fuzzing.
- [ ] Pick one parser/validator boundary.

**Afternoon**
- [ ] Add property-based tests or a small fuzz target if time and tooling permit.
- [ ] Test malformed and unexpected inputs.
- [ ] Record crashes and fixes without exaggerating the coverage.

**Evening**
- [ ] Document what was tested and what remains untested.
- [ ] Commit.

**Deliverable:** one stronger input-testing layer.

### Day 21 — 16 Jan: Week 3 review and security review

**Morning**
- [ ] Perform a structured review against the threat model.
- [ ] Mark each mitigation as implemented, partial, deferred, or not implemented.

**Afternoon**
- [ ] Fix the highest-risk issue you can reproduce.
- [ ] Run formatting, linting, tests, and dependency checks.

**Evening**
- [ ] Publish Week 3 progress with one real engineering lesson and one remaining limitation.
- [ ] Write weekly review.

**Deliverable:** security review and prioritised remediation list.

### Day 22 — 17 Jan: CI pipeline

**Morning**
- [ ] Create GitHub Actions workflow.
- [ ] Run `cargo fmt --check`, `cargo clippy -- -D warnings`, and `cargo test`.

**Afternoon**
- [ ] Ensure CI runs on pull requests and pushes.
- [ ] Fix failures rather than weakening checks without justification.
- [ ] Review permissions granted to the workflow.

**Evening**
- [ ] Add CI status and local commands to README.
- [ ] Commit.

**Deliverable:** reproducible CI checks.

### Day 23 — 18 Jan: Reproducible deployment

**Morning**
- [ ] Decide whether a container is useful for this scope.
- [ ] Document local deployment first.

**Afternoon**
- [ ] Add a minimal Dockerfile only if it improves reproducibility.
- [ ] Run as a non-root user where feasible.
- [ ] Avoid embedding secrets in image layers.
- [ ] Verify database persistence and configuration.

**Evening**
- [ ] Write deployment and rollback notes.
- [ ] Commit.

**Deliverable:** reproducible local/container run instructions.

### Day 24 — 19 Jan: Observability and operations

**Morning**
- [ ] Define health checks and useful operational signals.
- [ ] Separate application audit events from diagnostic logs.

**Afternoon**
- [ ] Add safe startup/shutdown behaviour.
- [ ] Document backup, restore, disk-full, and corrupted-database considerations.
- [ ] Check that diagnostics do not leak secrets.

**Evening**
- [ ] Create a small operations runbook.
- [ ] Commit.

**Deliverable:** basic runbook and operational considerations.

### Day 25 — 20 Jan: Documentation as a CTO

**Morning**
- [ ] Rewrite README for a developer who has never met you.
- [ ] Include problem, scope, features, architecture, setup, test, demo, limitations.

**Afternoon**
- [ ] Complete architecture diagram and decision records.
- [ ] Add threat model summary and security contact/reporting guidance.
- [ ] Clearly label experimental or incomplete features.

**Evening**
- [ ] Ask one technically capable person to review the repository if available.
- [ ] Record their questions without becoming defensive.

**Deliverable:** another engineer can understand and run the project.

### Day 26 — 21 Jan: Code review and refactoring freeze

**Morning**
- [ ] Read every module as a reviewer.
- [ ] Look for duplicated logic, unclear names, hidden assumptions, panics, and over-complex abstractions.

**Afternoon**
- [ ] Refactor only defects that improve clarity, correctness, or security.
- [ ] Re-run the full test suite after each meaningful change.

**Evening**
- [ ] Write a review checklist and list of deferred improvements.
- [ ] Commit.

**Deliverable:** cleaner, reviewable codebase.

### Day 27 — 22 Jan: Demonstration

**Morning**
- [ ] Prepare a 3–5 minute demo: start service, submit event, retrieve event, verify chain, show a rejected invalid request.

**Afternoon**
- [ ] Record a screen demo with no secrets or personal data visible.
- [ ] Prepare a simple architecture slide/diagram.
- [ ] Practise explaining one security trade-off.

**Evening**
- [ ] Publish a GitHub release candidate or v1 milestone only if checks pass.
- [ ] Commit final demo instructions.

**Deliverable:** reproducible demo.

### Day 28 — 23 Jan: Portfolio and career positioning

**Morning**
- [ ] Update GitHub profile with accurate skills and project.
- [ ] Pin SentinelLog only if it is presentable and complete enough.

**Afternoon**
- [ ] Add project to CV/portfolio with factual bullets: what you built, technologies, tests, security controls, limitations.
- [ ] Do not claim expert, enterprise-grade, unbreakable, or production-certified.

**Evening**
- [ ] Publish a LinkedIn technical write-up linking to the repository.
- [ ] Send the repository to one trusted engineer for feedback.

**Deliverable:** credible public project entry and technical write-up.

### Day 29 — 24 Jan: Independent skills assessment

**Morning**
- [ ] Without AI, explain ownership, error handling, async runtime, API flow, storage design, and hash-chain limitations.
- [ ] Rebuild one small module or test from memory.

**Afternoon**
- [ ] Fix one issue from reviewer feedback if valid.
- [ ] Write ten interview questions and answer them in your own words.
- [ ] Identify three knowledge gaps for the next 60 days.

**Evening**
- [ ] Score the project against the definition of done.
- [ ] Do not hide failed checks.

**Deliverable:** self-assessment and next learning backlog.

### Day 30 — 25 Jan: Final review and next 60 days

**Morning**
- [ ] Run all checks from a clean clone.
- [ ] Verify README instructions on a fresh environment if possible.
- [ ] Tag a release only if the release criteria are met.

**Afternoon**
- [ ] Write a 30-day retrospective: shipped, learned, failed, avoided, and evidence.
- [ ] Compare Day 1 and Day 30 confidence scores.
- [ ] Choose one next 60-day focus based on evidence, not excitement.

**Evening**
- [ ] Publish a factual retrospective.
- [ ] Archive the daily log.
- [ ] Rest. Do not immediately start five new projects.

**Deliverable:** final project, retrospective, and 60-day continuation plan.

---

## 4. Where to post and what to maintain

### GitHub — source of truth

**Post/maintain:**
- Code, issues, pull requests, releases, README, architecture decisions, threat model, test plan, limitations.
- Small meaningful commits.
- Clear issue titles and reproducible bug reports.

**Rules:**
- Never commit secrets or `.env` files.
- Use `.env.example` with fake values only.
- Keep `Cargo.lock` for this application.
- Do not claim security guarantees you have not tested.
- Use Issues for future ideas; do not interrupt the sprint to implement them.

### LinkedIn — professional progress

Post **once per week**, not every few hours.

**Week 1 post — commitment**
> I’m starting a 30-day Rust security engineering sprint. My focus is to strengthen my Rust fundamentals and build a small defensive security event/audit service. I’ll document the architecture, threat model, testing, and limitations openly. The goal is not to claim expertise in 30 days; it is to build measurable engineering discipline and publish work that can be reviewed.

**Week 2 post — working vertical slice**
> This week I built the first working slice of SentinelLog, a Rust-based security event and audit-log project. I focused on typed event models, request validation, persistence, and clear API behaviour. I also documented the initial threat model. It is an educational project, not a production SIEM. Repository: [GitHub URL]

**Week 3 post — security learning**
> A lesson from building a security-focused Rust service: a control is only useful when its assumptions and limitations are understood. I worked on safe error handling, bounded requests, dependency review, and tests for tamper-evident audit records. One thing I learned: a hash chain can reveal some changes, but it does not make a database immutable.

**Week 4 post — finished work**
> I completed a 30-day engineering sprint around SentinelLog, a small Rust defensive-security project. The repository includes the implementation, tests, CI, architecture notes, threat model, and limitations. I’m sharing it for technical feedback, especially on Rust design, testing, and security assumptions. Repository: [GitHub URL]

### Technical writing — Hashnode or DEV

Publish one deeper article in Week 4:
- Title: **Building a Tamper-Evident Audit Log in Rust: Design, Tests, and Limitations**
- Include a diagram, threat model, test cases, trade-offs, and what the implementation does not protect against.
- Do not copy documentation or use AI-generated claims without checking them.

### What not to post

- Screenshots containing credentials, private dashboards, customer records, or personal data.
- “I am a Rust expert” after one month.
- Fake metrics, fake users, fake performance benchmarks, or fabricated security findings.
- Every small commit as a LinkedIn post.
- Confidential internship, employer, or client information.

---

## 5. Your daily tracker

Copy this block once per day into `daily-log.md`.

```markdown
## Day __ / 30 — Date:

### Today's one must-finish outcome
-

### Deep work
- Rust: __ minutes
- Project: __ minutes
- Security study/review: __ minutes
- Communication/docs: __ minutes

### Evidence
- Commit / PR:
- Test command and result:
- Screenshot/demo/note:
- What works now:

### Learning (from memory, not copied)
1.
2.
3.

### Blocker
- What failed?
- What did I try?
- What is the next smallest step?

### Discipline
- [ ] No unrelated project switching
- [ ] No unnecessary tool customization
- [ ] AI output understood and verified
- [ ] Exercise / movement
- [ ] 7.5+ hours sleep planned

### Honest score (1–5)
- Focus:
- Technical effort:
- Delivery:
- Health:

### Tomorrow's first task
-
```

### Weekly scorecard

| Metric | Week 1 | Week 2 | Week 3 | Week 4 |
|---|---:|---:|---:|---:|
| Days with honest log | /7 | /7 | /7 | /7 |
| Meaningful commits |  |  |  |  |
| Tests added |  |  |  |  |
| Bugs fixed |  |  |  |  |
| Concepts explained without AI |  |  |  |  |
| Public updates |  |  |  |  |
| Sleep/exercise consistency |  |  |  |  |

**Do not optimise for commit count.** Optimise for working features, understandable code, tests, resolved defects, and useful feedback.

---

## 6. Rules for using AI without becoming dependent

Before asking AI to write code:
1. State the problem in your own words.
2. Write a possible solution or pseudocode.
3. Ask for edge cases and design criticism.
4. If you request code, ask for the reasoning and risks.
5. Read every line you accept.
6. Run tests and add your own negative tests.
7. Close the AI window and explain the implementation from memory.

Use prompts like:

- “Review this Rust function for correctness, error handling, and security assumptions. Do not rewrite it yet.”
- “Give me edge cases for this input validator.”
- “Explain the ownership and borrowing decisions in this code.”
- “Act as a skeptical senior security reviewer. Identify what this test suite does not prove.”
- “Ask me questions to check whether I understand this module. Do not give answers until I attempt them.”

Never ask AI to certify your software as secure. Security assurance requires a defined scope, evidence, review, and testing.

---

## 7. CTO development: practise decisions, not titles

For every meaningful design decision, write a short Architecture Decision Record (ADR):

```markdown
# ADR-001: [Decision title]

## Context
What problem are we solving?

## Options considered
1.
2.
3.

## Decision
What did we choose?

## Why
What evidence or constraints support it?

## Trade-offs
What gets better? What gets worse?

## Security impact
What new risks or controls does this introduce?

## Revisit when
What evidence would make us change this decision?
```

A CTO must be able to:
- Explain trade-offs to engineers and non-engineers.
- Prioritise reliability and security against delivery time.
- Estimate work honestly.
- Make decisions with incomplete information.
- Recruit and trust people with deeper expertise.
- Own failures and communicate them clearly.
- Understand business constraints, customer needs, cash, and risk.

Do not add “CTO” to your identity as a substitute for practising these responsibilities.

---

## 8. Learning references

Use primary documentation first. Read only what supports the task you are doing that day.

- The Rust Book: https://doc.rust-lang.org/book/
- Rust standard library: https://doc.rust-lang.org/std/
- Rust API Guidelines: https://rust-lang.github.io/api-guidelines/
- Rustonomicon (advanced; do not rush it): https://doc.rust-lang.org/nomicon/
- Tokio tutorial: https://tokio.rs/tokio/tutorial
- Axum documentation: https://docs.rs/axum/latest/axum/
- OWASP Top 10: https://owasp.org/www-project-top-ten/
- OWASP Cheat Sheet Series: https://cheatsheetseries.owasp.org/
- OWASP ASVS: https://owasp.org/www-project-application-security-verification-standard/
- NIST Secure Software Development Framework: https://csrc.nist.gov/Projects/ssdf
- GitHub Actions documentation: https://docs.github.com/actions
- Cargo documentation: https://doc.rust-lang.org/cargo/

Do not attempt to read all of these in 30 days. Select the relevant section for the day's task.

---

## 9. The 30-day score: pass/fail, not feelings

At the end, answer these questions with links or evidence:

1. Can another developer clone and run the project?
2. Can you explain the request path from HTTP handler to storage?
3. Can you explain ownership and error handling in the important modules?
4. Can you explain what the hash chain detects and what it cannot detect?
5. Do negative tests exist for malformed, oversized, and invalid input?
6. Does CI run formatting, linting, and tests?
7. Have you reviewed dependencies and documented unresolved issues?
8. Can you explain the threat model and residual risks?
9. Did you publish four honest weekly updates?
10. Can you demo the project without AI operating it for you?

**Pass condition:** the core project works, checks pass, limitations are explicit, and you can defend the design. If it is incomplete, report it as incomplete. Honest unfinished work is more valuable than a dishonest “finished” claim.

---

## 10. Your personal contract

Read this every morning:

> For the next 30 days, I will not confuse ambition with achievement. I will not start another project because today's task became difficult. I will not use tools, AI, titles, or presentations to hide gaps in my understanding. I will build one thing, test it, document it, expose it to review, and learn from what breaks. My goal is not to look like a CTO. My goal is to become more capable of carrying the responsibility.

**Signed:** Jadav Madhavkumar H.  
**Start date:** 27 December 2026  
**Review date:** 25 January 2027

---

## 11. Historical perspective: what to learn from Elon Musk

Musk's early career was not a 30-day transformation. He co-founded Zip2 in 1995, moved into X.com and the business that became PayPal, and founded SpaceX in 2002; he also became an early major investor and later CEO of Tesla. The sequence involved teams, capital, market timing, setbacks, and institutional customers—not just personal productivity.

Useful sources to study:
- Stanford eCorner, Musk's 2003 talk: https://ecorner.stanford.edu/videos/377/Career-Development/
- EBSCO biography and early company history: https://www.ebsco.com/research-starters/biography/elon-musk/
- NASA's SpaceX CRS-1 press kit and company milestones: https://www.nasa.gov/wp-content/uploads/2015/06/694074main_SpaceXCRS-1PressKit.pdf
- Wharton on Musk's early ventures: https://knowledge.wharton.upenn.edu/article/harnessing-the-sun-and-outer-space-elon-musks-sky-high-vision/

**Take the transferable lessons, not the mythology.** You are not trying to reproduce his life. You are trying to develop your own record of technical judgement, execution, integrity, and leadership.

