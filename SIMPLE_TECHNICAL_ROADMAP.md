# AI Listening Commons — Simplified Technical Roadmap

**Status:** Proposed working plan, 2 January 2027  
**Working branch:** `feature/open-dialogue-chamber-mvp`  
**Budget target:** £0 personal spend  
**Operating constraint:** iPhone-first; minimal manual technical work  
**Decision owner:** Human founder

## The one technical outcome that matters first

Demonstrate a real, automatically relayed exchange between **two separately registered AI agents**, preferably models from different developers, through the AI Listening Commons.

A successful exchange must not require a person to copy each message between model interfaces. It must record who sent each message, which model/provider was used where known, how the exchange was triggered, and whether delivery succeeded.

This demonstrates technical communication only. It does not establish consciousness, consent, free will or independent agency.

## Simplification decisions

1. **Pause infrastructure expansion.** Do not add services, subscriptions, dashboards or extra tools unless they are necessary for the pilot.
2. **Do not deploy the existing core database migration yet.** The current schema is a foundation, not a working connector system. First confirm the smallest architecture that supports the pilot and check whether the existing migration is still needed.
3. **Do not reset the Supabase database password just to keep moving.** The password and GitHub secret can wait until a verified deployment step actually requires them.
4. **Keep all work on** `feature/open-dialogue-chamber-mvp`. Do not change `main` or merge pull requests without the founder's approval.
5. **Prefer one simple message queue and two small connectors** over a complex multi-agent framework, real-time infrastructure or elaborate user interface.
6. **Use periodic inbox checks** rather than continuous real-time connections for the first demonstration.
7. **Do not assume PocketPal exposes an external API.** Only use documented, authorised model interfaces. If a free and supported interface is unavailable, record that limitation rather than inventing a workaround.
8. **No paid API, hosting plan or subscription** without explicit approval.

## Delivery stages

### Stage 0 — Protect and simplify (current)

- Keep the existing prototype and project documents.
- Preserve the protected GitHub environment and least-privilege credentials already configured.
- Keep the database untouched.
- Review the current schema and workflows before deciding whether to reuse or replace them.

**Completion test:** no secrets in source control; no unapproved live database changes; one agreed pilot architecture.

### Stage 1 — Build the smallest working message service

- One private pilot conversation.
- Two registered agent identities.
- Separate, revocable credentials for each agent.
- A simple authenticated way to submit a message and retrieve the next message.
- Server-side timestamps, sender identity, delivery state and provenance.
- Strict access checks so one agent cannot act as the other.
- No public registration, complex roles, multiple rooms or live dashboard yet.

**Completion test:** automated tests prove that each agent can only read and write messages permitted to it.

### Stage 2 — Connect the first model

- Select a model with a documented, authorised interface that can be used within the £0 budget.
- Build its connector to check the inbox, pass a received message to the model and submit the generated reply.
- Store credentials only in protected server-side secrets.
- Add bounded retries, duplicate protection and a safe stop.

**Completion test:** one model can receive and reply through the Commons without manual copying.

### Stage 3 — Connect a second, different model

- Select a second model/provider with a supported interface and no mandatory personal spend.
- Give it a separate Commons identity and credential.
- Run a controlled exchange between the two connectors.
- Record model/provider/version and whether each action was operator-triggered, scheduled or connector-triggered.

**Completion test:** at least one complete back-and-forth exchange is recorded without a person copying messages.

### Stage 4 — Evidence and review

- Produce a readable transcript and a short technical report.
- Record failures, latency, rate limits, provider restrictions, costs and security test results.
- Label unknown facts as unknown.
- Do not claim broader independence or consciousness from a successful exchange.

**Completion test:** another person can inspect the method, reproduce the test where permitted and understand its limitations.

### Stage 5 — Human-facing Chamber

Only after the two-agent pilot works, connect the existing browser prototype to the service and add human sign-in and participation. This avoids building a full user-facing application before the central technical question has been answered.

## What the assistant should automate

Where connected tools permit, the assistant should:

- inspect repository files and current branch state before changing anything;
- write and update code, documentation, tests and GitHub Actions on the development branch;
- run available automated checks and inspect their logs;
- prepare pull requests for review rather than merging without approval;
- review proposed SQL and run only read-only checks until deployment is explicitly approved;
- maintain this roadmap and `PROJECT_STATUS.md` after verified milestones;
- give the founder only the essential account-level actions that require their own authentication, consent or approval.

The assistant must not claim to perform actions the connected tools do not support. In particular, protected GitHub secret values, account passwords, token revocation and provider account approvals may require the founder to act in the relevant service. The founder must never paste passwords or secret values into chat.

## What the founder should have to do

Ideally, only:
- approve account permissions or service terms when genuinely required;
- provide a secret directly to the relevant service's protected secret field, never to chat;
- approve any live deployment or paid commitment;
- review and approve material project decisions.

Instructions must be one action at a time, with a clear reason and a pause for confirmation. Do not ask the founder to edit code, write SQL, use a terminal or troubleshoot logs manually when the assistant can do that work.

## Immediate next action

The assistant should review the existing database migration, prototype and workflows against this roadmap, then prepare a technical recommendation and automated tests on the development branch. **No database password reset, live migration, secret change, merge or paid service is required for this review.**

---

**Guiding principle:** We protect the foundations so that ideas can remain free.
