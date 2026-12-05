# Neurosymbolic Agent Guardrails

Portfolio Milestone 3, the capstone (Phase 4, Modules 7 and 8).

An LLM agent whose claims and proposed actions are checked by a symbolic
layer (the Milestone 2 ontology and SHACL shapes, plus deterministic rules
building on Milestone 1) before they are accepted or executed.

The project includes an evaluation that compares the LLM alone with the
LLM + symbolic layer on a fixed test set, reporting violation rate,
groundedness, false-block rate, latency, and cost.

Directories:

- `src/` - application and guardrail implementation
- `ontologies/` - ontologies and shapes used by the system
- `data/` - fixtures, examples, and the evaluation set
- `tests/` - deterministic behavior and integration tests
- `docs/` - architecture and evaluation results
