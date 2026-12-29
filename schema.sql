-- BrainBox V5: profiles, public player directory, restricted profile updates.
create table if not exists public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 display_name text not null default 'Player' check (char_length(display_name) between 1 and 20),
 total_points integer not null default 0 check (total_points >= 0),
 games_played integer not null default 0 check (games_played >= 0),
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
drop policy if exists "Profiles are publicly readable" on public.profiles;
create policy "Profiles are publicly readable" on public.profiles for select to anon, authenticated using (true);
drop policy if exists "Players update their own profile" on public.profiles;
create policy "Players update their own profile" on public.profiles for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);
revoke update on table public.profiles from anon, authenticated;
grant update (display_name) on table public.profiles to authenticated;
grant select on table public.profiles to anon, authenticated;
grant usage on schema public to anon, authenticated;
create or replace function public.handle_new_brainbox_user()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
 insert into public.profiles (id, display_name)
 values (new.id, coalesce(nullif(new.raw_user_meta_data ->> 'display_name',''),'Player'))
 on conflict (id) do nothing;
 return new;
end;
$$;
drop trigger if exists on_brainbox_user_created on auth.users;
create trigger on_brainbox_user_created after insert on auth.users
for each row execute procedure public.handle_new_brainbox_user();
