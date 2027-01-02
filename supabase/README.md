# Supabase database setup and automation

## Current position

The AI Listening Commons repository is the source of truth for database
structure. Supabase is the hosted database. SQL migrations are versioned in
GitHub so changes can be reviewed, repeated and tracked rather than entered
column-by-column in the dashboard.

The first migration is:

`supabase/migrations/20261228000100_commons_core.sql`

It aligns the manually created `participants` and `conversations` tables,
adds `messages` and `audit_records`, creates the core foreign keys and
indexes, and enables Row Level Security (RLS).

## Important safety boundary

- The migration intentionally creates **no permissive client access policies**.
- RLS without policies blocks ordinary `anon` and `authenticated` client
  access. This is intentional until the project implements and tests the
  mapping between Supabase Auth users and Commons participants.
- Never put a database password, service-role key, access token or other
  secret in this repository, the browser application, screenshots or chat.
- The Supabase service-role key bypasses RLS and must remain server-side.
- Do not connect a public frontend to these tables until the access policies
  and authentication model have been reviewed and tested.
- Do not enable automatic deployment until a protected GitHub secret and a
  reviewed deployment workflow are in place.

## Applying the first migration

The migration is designed for the two starter tables created manually in
the Supabase dashboard during the initial setup. Before applying it:

1. Confirm the Supabase project is the AI Listening Commons project.
2. Check whether either starter table contains records. The migration will
   stop rather than invent values if required fields contain NULLs, or if a
   non-NULL `conversations.created_by` value does not match a participant.
   In particular, check `participants.participant_type`, both `created_at`
   columns, `conversations.title`, and creator references.
3. If the project contains data you need, create and verify a backup first.
4. Review the complete SQL file in this repository.
5. Apply it once through Supabase SQL Editor, or later through the Supabase
   CLI migration workflow. Do not paste it into an already-running query
   without first opening a fresh query tab.
6. Verify that all four tables exist and that RLS is enabled.

The migration is wrapped in a transaction. If a statement fails, the
transaction should roll back rather than leave a partially applied schema.

## Current migration scope

- `participants`: registered human and AI participant profiles.
- `conversations`: Chamber discussion rooms.
- `messages`: persisted messages, sender, participant type, provenance and
  optional model/provider/connector metadata.
- `audit_records`: minimal event records for later security and governance
  review.

This is a core schema foundation, not a complete production system. It does
not yet implement sign-in, participant-to-auth-user mapping, conversation
membership, client access policies, realtime subscriptions, moderation
workflows or AI connectors.

## Automation roadmap

1. Keep migrations in GitHub and review them before applying.
2. Use the Supabase CLI migration workflow for repeatable deployments.
3. Add GitHub Actions only after the Supabase project reference and a
   least-privilege deployment credential can be stored as protected GitHub
   secrets. Never commit secrets.
4. Require manual approval for production database deployments while the
   project is an early pilot.
5. Add automated schema checks and access-control tests before enabling
   unattended deployment.

No live Supabase deployment has been run. The GitHub Environment
`supabase-production` has been created and the `SUPABASE_ACCESS_TOKEN`
Environment secret has been added by the repository owner; the
`SUPABASE_DB_PASSWORD` Environment secret is still pending. Secret values
must never be recorded in this documentation.


## Read-only preflight before the first migration

Before applying `20261228000100_commons_core.sql`, run the read-only query in `preflight/20261228_commons_core_preflight.sql` through the Supabase SQL Editor. It reports row counts, NULLs in columns that the migration will make required, orphaned conversation creator references, and whether `messages` or `audit_records` already exist. The query makes no changes. Review the complete result first; any non-zero NULL/orphan check or an unexpected existing target table requires investigation before migration. The query has not yet been run against the live project.

Enabling the Supabase GitHub integration does not by itself execute database migrations. The Migrations page's CLI workflow remains a separate deployment mechanism. Do not run the core migration until the preflight is reviewed and the change is explicitly approved.


## Automated migration test

The workflow `.github/workflows/test-supabase-migration.yml` runs a migration test in a disposable PostgreSQL 17 database. It creates fixture starter tables, applies the core migration, and verifies that `messages` and `audit_records` exist, RLS is enabled on all four tables, and no client policies have been added. It runs on relevant pushes and pull requests and supports manual dispatch. It does not connect to the live Supabase project, deploy schema changes, or require Supabase secrets. The workflow is prepared but its first run must be checked before treating the test as passing.


## Manual production deployment workflow — reviewed 2 January 2027

A manual GitHub Actions workflow is now prepared at
`.github/workflows/deploy-supabase-migrations.yml`. It is restricted to
`feature/open-dialogue-chamber-mvp`, targets the configured AI Listening
Commons Supabase project reference, requires two explicit workflow-dispatch
confirmations (live preflight completed and live deployment approved), uses
the `supabase-production` GitHub Environment, previews pending migrations,
and then applies them using the Supabase CLI.

Before this workflow can run successfully, the GitHub Environment named
`supabase-production` must contain these Environment secrets in GitHub
Settings → Environments:

- `SUPABASE_ACCESS_TOKEN`: a Supabase personal access token scoped to the
  intended project. Avoid legacy full-account tokens and unnecessary
  Management API permissions.
- `SUPABASE_DB_PASSWORD`: the database password for the intended Supabase
  project.

Create these secrets only in GitHub's Environment secret settings. Never put
them in repository files, workflow YAML, issues, screenshots or chat. The
project reference is an identifier, not a password.

The workflow is **manual only**; it does not deploy on every push. It is
configured to stop unless both confirmation inputs are true. The live
read-only preflight in `preflight/20261228_commons_core_preflight.sql` must
first be run and reviewed in Supabase SQL Editor. Any non-zero NULL/orphan
check, unexpected existing target table, or uncertainty about existing data
means stop and investigate; do not confirm deployment. Back up data first
if any existing records need to be retained.

The first deployment must be treated as a controlled operation. After the
workflow is configured, inspect its dry-run output and confirm the target
project before allowing the apply step. The workflow has been added to GitHub but has **not** been run against the
live Supabase project. The assistant has not received or handled any secret
values, and no live database changes have been made. The successful disposable-database test is separate from this
deployment workflow.

The GitHub Environment is an additional boundary for storing credentials.
If required-reviewer protection is configured, understand GitHub's reviewer
eligibility rules before relying on it; the two workflow confirmation inputs
remain mandatory regardless.


### GitHub workflow activation note

The workflow file is present on the default branch from the previously
approved initial merge, so GitHub's `workflow_dispatch` trigger is available.
The default-branch copy is older (it still uses the legacy setup action).
The reviewed, updated copy is on
`feature/open-dialogue-chamber-mvp`. When manually dispatching, select that
feature branch so GitHub runs the updated copy. Do not merge or change
`main` without the founder's separate approval.

The workflow now uses the Supabase CLI v3 direct-remote pattern:
`supabase db push --remote="$SUPABASE_PROJECT_REF" --dry-run` for preview,
followed by `supabase db push --remote="$SUPABASE_PROJECT_REF" --yes` only
after the separate apply approval. It does not run `supabase link`; this
avoids the extra Management API permissions that `supabase link` requires.
The workflow runs `supabase init` on the temporary GitHub Actions runner to
create CLI configuration for that run; no generated configuration is
committed. The database password is supplied only to the CLI steps through
the protected `SUPABASE_DB_PASSWORD` environment secret. The Supabase CLI
is pinned to version 3.8.0 for repeatability.


### Two-stage deployment gate

The deployment workflow now has two separate manual modes. First run it in
`preview` mode after the live preflight; it targets the project explicitly
with `supabase db push --remote="$SUPABASE_PROJECT_REF" --dry-run` and does
not apply changes. Inspect the completed run and confirm the target project
and migration list. Only then run the workflow again in `apply` mode and
set the explicit live-deployment confirmation to true. The apply step is
skipped in preview mode. This separation ensures the dry-run can be reviewed
before a second, explicit apply action.
