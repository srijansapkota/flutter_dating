create or replace function public.enforce_minimum_age_on_users()
returns trigger
language plpgsql
as $$
begin
  if new.birthdate is not null
     and new.birthdate > (current_date - interval '18 years')::date then
    raise exception 'You must be at least 18 years old' using errcode = '23514';
  end if;
  return new;
end;
$$;

drop trigger if exists enforce_minimum_age on public.users;
create trigger enforce_minimum_age
before insert or update of birthdate on public.users
for each row execute function public.enforce_minimum_age_on_users();

create or replace function public.enforce_minimum_age_on_signup()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  signup_birthdate date;
begin
  if new.raw_user_meta_data ? 'birthdate' then
    begin
      signup_birthdate := (new.raw_user_meta_data ->> 'birthdate')::date;
    exception when others then
      raise exception 'Invalid birthdate' using errcode = '22007';
    end;

    if signup_birthdate > (current_date - interval '18 years')::date then
      raise exception 'You must be at least 18 years old' using errcode = '23514';
    end if;
  end if;
  return new;
end;
$$;

drop trigger if exists enforce_minimum_age_on_signup on auth.users;
create trigger enforce_minimum_age_on_signup
before insert on auth.users
for each row execute function public.enforce_minimum_age_on_signup();
