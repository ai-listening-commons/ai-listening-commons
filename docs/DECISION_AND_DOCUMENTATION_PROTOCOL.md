# AI Listening Commons — Decision and Documentation Protocol

**Version:** 1.0  
**Status:** Adopted working procedure  
**Date:** 28 December 2026  
**Applies to:** Project decisions, commitments, changes and milestones recorded in the AI Listening Commons repository.

## 1. Purpose

The Commons must not depend on a particular conversation, assistant memory or individual remembering to update project records. This protocol ensures that agreed decisions are recorded accurately and reflected in the documents they affect.

**Core rule: No substantive project decision is considered fully documented until its implications have been reflected in all relevant project records.**

This does not mean editing every file after every decision. Only documents materially affected by the decision should be changed.

## 2. What counts as a decision?

Record substantive decisions that change or clarify the project's:

- Purpose, principles, Charter or long-term direction.
- Governance, participation, safety, rights, responsibilities or accountability.
- Research questions, methods, evidence standards or findings.
- Technical architecture, security, data handling, implementation scope or milestones.
- Institutional structure, sustainability, finances, ownership or intellectual property.
- External engagement, partnerships, public commitments or representation.
- Project priorities, constraints, approved plans or completed milestones.

Routine conversation, brainstorming and unaccepted suggestions do not automatically become decisions.

## 3. Record the status accurately

Every item must be clearly identified as one of the following:

- **Agreed decision:** explicitly accepted by the founder or through an authorised project process.
- **Proposal:** suggested but not yet approved.
- **Open question:** requires further research, discussion or a decision.
- **Action:** an agreed task that has not yet been completed.
- **Completed milestone:** work has been carried out and verified.
- **Superseded decision:** replaced by a later decision; retain the history and explain what changed.

Discussion or apparent agreement must not be presented as approval where the user's intention is unclear. Ask one concise clarification when necessary.

## 4. Documentation workflow

After each substantive decision:

1. **Capture it:** record the date, decision wording, status, rationale and any conditions or limits.
2. **Identify affected records:** check which existing documents need an amendment, cross-reference or status update.
3. **Update the source document:** amend the Charter, Governance Protocol, research notes, technical specification or other authoritative document where the decision belongs.
4. **Update continuity records:** update `AI_COLLABORATION_CONTEXT.md` and/or `PROJECT_STATUS.md` when the decision affects future work, current priorities, project status or handover context.
5. **Check related documents:** identify contradictions, duplicated wording, stale statements or references that now need correction. Do not make unrelated changes.
6. **Commit the changes:** use a clear commit message on the active development branch. Do not change `main` or merge without deliberate review and approval.
7. **Verify:** re-fetch each changed file from GitHub and confirm the intended content is present. A successful write response alone is not sufficient verification.
8. **Report back:** tell the founder which files changed, what was recorded, what remains open, the commit references and whether verification succeeded.

## 5. Document selection guide

Use this as a guide, not an automatic requirement to edit every listed file:

| Decision area | Primary record | Continuity or supporting records |
|---|---|---|
| Foundational principles or rights | `docs/PROJECT_CHARTER.md` | `AI_COLLABORATION_CONTEXT.md`, `PROJECT_STATUS.md`, relevant research notes |
| Governance and participation | `governance/GOVERNANCE_PROTOCOL.md` and relevant policy | Charter, collaboration context, project status |
| Research questions, methods or findings | `docs/COEXISTENCE_RESEARCH_NOTES.md` or relevant research file | Collaboration context, project status |
| Technical architecture or API | Relevant technical specification and implementation files | Project status, collaboration context |
| Prototype or implementation milestone | Relevant prototype/source files and README where appropriate | Project status, collaboration context |
| Institutional or financial planning | Relevant governance or sustainability document | Project status, collaboration context |
| Long-term direction or parked idea | Collaboration context or relevant strategy document | Project status where it affects priorities |

## 6. Accuracy and change control

- Preserve the distinction between an agreed principle, a proposal and an implemented capability.
- Never describe a planned feature, policy or safeguard as operational until it has been implemented and tested.
- Preserve important rationale, limitations, dissent and unresolved questions where relevant.
- Do not silently overwrite historical decisions. Mark them as superseded and record the replacement and date.
- Avoid unnecessary duplication. Where possible, maintain one authoritative version and use concise references elsewhere.
- Do not invent decisions, dates, evidence, approvals, technical results or external recognition.
- If repository access, permissions or tools prevent an update, say so clearly, identify the pending change and do not claim it has been completed.
- Respect privacy and security. Do not place secrets, private credentials or unnecessary identifying information in public project files.

## 7. Branch and verification rule

The active working branch is currently `feature/open-dialogue-chamber-mvp`. Project document changes should be made there unless a later agreed workflow changes this.

The `main` branch must remain untouched unless the founder has deliberately approved review and promotion of the relevant work.

After updates, verify the exact files and branch. Record commit identifiers in the project status or handover record when useful.

## 8. Continuity between conversations

At the start of a new project conversation, consult:

1. This protocol.
2. `AI_COLLABORATION_CONTEXT.md`.
3. `PROJECT_STATUS.md`.
4. The relevant source documents for the task at hand.

Verify the live repository state before claiming that a change or milestone is complete. If context records conflict, investigate the source documents and latest verified commits rather than guessing.

## 9. Adoption

This protocol is an adopted working procedure for project documentation. It does not itself amend the Charter, create a new governance body, grant additional authority or change the approval requirements for substantive decisions.

The procedure may itself be reviewed and improved through the same transparent documentation practice.

**Working commitment:** Decisions should be traceable, documents should agree, and future contributors should be able to understand not only what the Commons decided, but why, when and whether the decision was actually implemented.
