# Deterministic Logistics Rule Engine

Portfolio Milestone 1 (Phase 1, Modules 1 and 2).

Prolog rules for routing and constraints in the shared domain, exposed through
a Python API (`janus-swi`), with tests and example scenarios. These rules are
reused by the capstone guardrail system in Milestone 3.

Status: in progress. `src/routes.pl` contains the first routing rules
(`edge/2`, `reachable/2`, `path/3`).

Directories:

- `src/` - Prolog rules and Python integration code
- `tests/` - `plunit` and `pytest` tests
- `examples/` - sample scenarios and usage demonstrations
- `docs/` - design decisions and architecture notes

Practice exercises that are not part of this project live in `notes/prolog/`.
