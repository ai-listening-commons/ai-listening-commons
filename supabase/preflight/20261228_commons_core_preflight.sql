-- AI Listening Commons: read-only preflight for commons_core migration
-- Run this in Supabase SQL Editor only after reviewing the results.
-- This script makes NO changes. Do not apply the migration if any *_null or
-- *_orphaned check is non-zero, or if messages/audit_records already exist
-- and their structure has not been reviewed.

select 'participants_total' as check_name, count(*)::bigint as affected_rows
from public.participants
union all
select 'participants_missing_type', count(*)::bigint
from public.participants
where participant_type is null
union all
select 'participants_missing_created_at', count(*)::bigint
from public.participants
where created_at is null
union all
select 'conversations_total', count(*)::bigint
from public.conversations
union all
select 'conversations_missing_title', count(*)::bigint
from public.conversations
where title is null
union all
select 'conversations_missing_created_at', count(*)::bigint
from public.conversations
where created_at is null
union all
select 'conversations_orphaned_creator', count(*)::bigint
from public.conversations c
left join public.participants p on p.id = c.created_by
where c.created_by is not null
  and p.id is null
union all
select 'messages_table_already_exists', count(*)::bigint
from information_schema.tables
where table_schema = 'public' and table_name = 'messages'
union all
select 'audit_records_table_already_exists', count(*)::bigint
from information_schema.tables
where table_schema = 'public' and table_name = 'audit_records'
order by check_name;
