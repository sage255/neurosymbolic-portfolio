# Agent & Ontology Portfolio

Applied Neurosymbolic AI: Prolog rule engines, OWL/SHACL ontologies, knowledge
graphs, and deterministic guardrails that validate what LLM agents say and do.

---

## 🎯 Program Overview & Goals
* **Focus Areas:** Symbolic Logic, Semantic Web Modeling, Knowledge Graphs,
  LLM Engineering, and Agentic AI Governance
* **Target Outcome:** Three tested, documented, reproducible portfolio projects
  built on **one shared domain**, ending in a capstone where a symbolic layer
  (ontology, SHACL shapes, and deterministic rules) checks an LLM agent's
  claims and actions before they are accepted.
* **Measured, not promised:** The capstone does not claim to eliminate
  hallucinations. It reports how much the symbolic layer reduces ungrounded
  and non-compliant outputs compared with an LLM-only baseline.
* **Shared domain:** One domain runs through all three projects so each one
  builds on the last. Candidate: logistics (routes, shipments, vehicles,
  compliance rules). Final choice is made at the end of Phase 1.

---

## 🗺️ Training Roadmap & Progress Tracker

### 🔁 Continuous Track (All Months)
Runs alongside every phase rather than being confined to one module.
* **Python:** Primary integration language for every project
* **Engineering:** Tests, CI, reproducible setup, and documentation for each milestone
* **Neural foundations:** Embeddings, vector search, and how LLMs fail
* **Write-ups:** One technical post per milestone explaining a key design decision

---

### 🟪 Phase 1: Logic Fundamentals & Programming Core (Months 1–2)
* **Module 1: Symbolic & Declarative Logic (Prolog)**
  * [x] Set up local SWI-Prolog environment
  * [ ] Master facts, rules, unification, backtracking, and recursion
  * [ ] Handle cyclic graphs safely (visited lists and tabling)
  * [ ] Write `plunit` tests for rule behavior
* **Module 2: Programming Fundamentals (Python)**
  * [ ] Master core data structures (lists, dictionaries) and OOP basics
  * [ ] Call Prolog from Python using `janus-swi`
  * [ ] Write `pytest` tests for the Python–Prolog interface
* **📁 Portfolio Milestone 1:**
  * [ ] Build and document a **Deterministic Logistics Rule Engine**: Prolog
    rules for routing and constraints in the shared domain, exposed through a
    Python API, with tests and example scenarios (`/01-prolog-scene-simulator`)
  * [ ] Choose the shared domain for Milestones 2 and 3

---

### 🟩 Phase 2: Semantic Web Modeling & Validation (Months 3–5)
* **Module 3: The Semantic Web Stack (RDF/RDFS/SPARQL)**
  * [ ] Model entities, classes, and properties as Subject-Predicate-Object triples
  * [ ] Write valid Turtle (`.ttl`) and N-Triples files manually
  * [ ] Load and query RDF from Python using `rdflib` and basic SPARQL
* **Module 4: Ontology Design & Validation (OWL, SHACL, Protégé)**
  * [ ] Install and configure Stanford Protégé
  * [ ] Implement OWL logical restrictions, symmetry, and transitivity
  * [ ] Check ontology consistency using a reasoner (HermiT or Pellet)
  * [ ] Validate data against closed-world constraints using SHACL (`pySHACL`)
  * [ ] Document when to use OWL reasoning versus SHACL validation
* **📁 Portfolio Milestone 2 (Part A):**
  * [ ] Design and document a **Domain Ontology** for the shared domain, with
    SHACL shapes, sample data, SPARQL test queries, and reasoner/validation
    reports (`/02-enterprise-domain-ontology`)

---

### 🟦 Phase 3: Knowledge Graphs & Advanced Querying (Months 6–8)
* **Module 5: Graph Databases (Triplestores & Neo4j)**
  * [ ] Run an RDF triplestore (Apache Jena Fuseki or GraphDB)
  * [ ] Load the Milestone 2 ontology and a larger dataset into the triplestore
  * [ ] Compare with a property graph: import RDF into Neo4j using n10s
* **Module 6: Querying Interconnected Data (SPARQL & Cypher)**
  * [ ] Write complex SPARQL queries (paths, aggregation, federation)
  * [ ] Write equivalent Cypher queries and compare the two models
  * [ ] Query open knowledge bases (Wikidata / DBpedia) to enrich domain data
* **📁 Portfolio Milestone 2 (Part B):**
  * [ ] Extend the Milestone 2 project into a **Queryable Knowledge Graph**:
    containerized graph store, reusable query library, and query tests
    (`/02-enterprise-domain-ontology`)

---

### 🟧 Phase 4: Neurosymbolic Integration & Agent Governance (Months 9–12)
* **Module 7: Knowledge-Grounded LLMs (GraphRAG)**
  * [ ] Use LLM structured outputs (JSON schemas) and tool calling
  * [ ] Extract triples from text with an LLM and validate them with SHACL
  * [ ] Implement GraphRAG: answer questions from the knowledge graph with
    citations to source triples
* **Module 8: Agentic AI Governance**
  * [ ] Express agent permissions as deterministic rules (Prolog, a policy
    engine such as OPA or Cedar, or the Z3 constraint solver)
  * [ ] Check every proposed agent action against rules and the ontology
    before execution
  * [ ] Build a fixed evaluation set of allowed, disallowed, and ambiguous cases
* **📁 Portfolio Milestone 3 (Capstone):**
  * [ ] Build and record a demo of a **Neurosymbolic Agent Guardrail System**
    in which ontology constraints, SHACL shapes, and deterministic rules
    validate an LLM agent's claims and actions
    (`/03-neurosymbolic-agent-guardrails`)
  * [ ] Publish an evaluation comparing LLM-only and LLM + symbolic layer on:
    violation rate, groundedness, false-block rate, latency, and cost

---

## ✅ Milestone Definition of Done
A milestone is complete only when it has:
* A README that opens with the problem, the result, and how to run it
* Automated tests (`plunit` and/or `pytest`) that pass in CI
* One-command setup (`pyproject.toml`, and Docker where services are needed)
* An architecture diagram and documented design decisions in `docs/`
* A short technical write-up of the most important design decision

---

## 📂 Repository Structure

```text
neurosymbolic-portfolio/
├── README.md
├── 01-prolog-scene-simulator/       # Milestone 1 (Phase 1)
│   ├── README.md
│   ├── src/                         # Reusable implementation
│   ├── tests/                       # Logic and wrapper tests
│   ├── examples/                    # Demonstrations and sample data
│   └── docs/                        # Architecture notes and written explanations
├── 02-enterprise-domain-ontology/   # Milestone 2 Parts A and B (Phases 2–3)
│   ├── README.md
│   ├── ontologies/                  # RDF/OWL source models and SHACL shapes
│   ├── data/                        # Ontology examples and datasets
│   ├── queries/                     # SPARQL and Cypher queries
│   └── docs/                        # Modeling decisions and validation results
├── 03-neurosymbolic-agent-guardrails/  # Milestone 3 capstone (Phase 4)
│   ├── README.md
│   ├── src/                         # Guardrail implementation
│   ├── ontologies/                  # Ontologies used by the system
│   ├── data/                        # Examples, fixtures, and evaluation data
│   ├── tests/                       # Deterministic behavior and integration tests
│   └── docs/                        # Architecture and evaluation documentation
└── notes/
    ├── README.md
    ├── prolog/
    ├── python/
    ├── rdf-owl/
    ├── graphs/
    └── agentic-ai/
```

The root is reserved for portfolio-wide documentation and the three milestone
projects. Implementation code and project-specific documentation stay inside
the corresponding project directory.

Directory conventions:

- `src/` contains reusable implementation code for the milestone.
- `tests/` contains behavior, unit, and integration tests.
- `examples/` contains demonstrations and small, reviewable sample inputs.
- `docs/` explains design decisions and records validation or evaluation results.
- `ontologies/` contains RDF/OWL source files and SHACL shapes.
- `data/` contains datasets and fixtures used with a project.
- `queries/` contains reusable SPARQL or Cypher queries.
- `notes/` contains learning exercises and notes that are not part of a
  milestone project. Practice files belong here, not in a project's `src/`.

The planned directories are scaffolded with `.gitkeep` placeholders so the
layout is visible from the start. A placeholder is removed once the directory
contains its first real artifact.

---

## 🛠️ Core Tech Stack
* **Logic & Reasoning:** SWI-Prolog, `janus-swi`, HermiT / Pellet, Z3 (optional)
* **Semantic Web:** RDF, RDFS, OWL, SHACL, Turtle, Protégé, `rdflib`, `pySHACL`
* **Graphs & Querying:** Apache Jena Fuseki or GraphDB, Neo4j + n10s, SPARQL, Cypher
* **AI & Integration:** Python, LLM APIs (structured outputs, tool calling),
  embeddings / vector search; LangChain or LlamaIndex optional
* **Governance:** Prolog rules, policy engine (OPA or Cedar)
* **Engineering:** `plunit`, `pytest`, GitHub Actions, Docker
