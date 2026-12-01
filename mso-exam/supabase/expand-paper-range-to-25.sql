-- Run in Supabase SQL Editor; preserves existing rows.
BEGIN;
alter table public.exam_states drop constraint if exists exam_states_paper_id_check;
alter table public.exam_states add constraint exam_states_paper_id_check check (paper_id between 1 and 25);
alter table public.exam_history drop constraint if exists exam_history_paper_id_check;
alter table public.exam_history add constraint exam_history_paper_id_check check (paper_id between 1 and 25);
COMMIT;
