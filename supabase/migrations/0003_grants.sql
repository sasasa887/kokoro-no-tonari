-- アプリ（ログインした利用者 = authenticated ロール）に必要な権限だけを付ける。
-- Supabase の「Grant API access to new tables automatically」はオフにしているため、ここで個別に付ける。
-- どの行を読み書きできるかは、0001_init.sql の RLS で本人の行だけに絞っている。
-- 未ログイン（anon）には何も付けない。

grant usage on schema public to authenticated;

grant select, insert, update, delete on public.profiles to authenticated;
grant select, insert, update, delete on public.sessions to authenticated;
grant select, insert, update, delete on public.messages to authenticated;
grant select, insert, update, delete on public.reflections to authenticated;

-- 操作ログは追加だけ（読み取りは管理用の集計で行う）
grant insert on public.events to authenticated;

-- 念のため、未ログインのロールからは明示的に外す
revoke all on public.profiles, public.sessions, public.messages, public.reflections, public.events from anon;
