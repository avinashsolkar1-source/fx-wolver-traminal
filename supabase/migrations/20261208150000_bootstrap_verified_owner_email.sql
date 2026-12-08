-- Promote only the exact owner email after Supabase confirms the email address.
-- The profile row is created by fxw__new_user() on auth.users INSERT first.
create or replace function public.fxw__owner_admin_bootstrap()
returns trigger
language plpgsql
security definer
set search_path = public, pg_temp
as $$
begin
  if lower(coalesce(new.email,'')) = 'avinashsolkar1@gmail.com'
     and new.email_confirmed_at is not null then
    update public.fxw_profiles
       set role = 'admin'
     where user_id = new.id;
  end if;
  return new;
end;
$$;

revoke all on function public.fxw__owner_admin_bootstrap() from public, anon, authenticated;

drop trigger if exists fxw_owner_admin_after_auth on auth.users;
create trigger fxw_owner_admin_after_auth
after insert or update of email_confirmed_at on auth.users
for each row execute function public.fxw__owner_admin_bootstrap();
