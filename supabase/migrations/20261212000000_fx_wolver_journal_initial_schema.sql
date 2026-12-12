CREATE TABLE public.bt_dataset_chunks (dataset_id uuid NOT NULL,
idx integer NOT NULL,
user_id uuid DEFAULT auth.uid() NOT NULL,
data jsonb NOT NULL,
CONSTRAINT bt_dataset_chunks_idx_check CHECK ((idx >= 0)),
CONSTRAINT bt_dataset_chunks_pkey PRIMARY KEY (dataset_id, idx));

CREATE TABLE public.bt_datasets (id uuid NOT NULL,
user_id uuid DEFAULT auth.uid() NOT NULL,
data jsonb NOT NULL,
created_at timestamp with time zone DEFAULT now() NOT NULL,
updated_at timestamp with time zone DEFAULT now() NOT NULL,
CONSTRAINT bt_datasets_pkey PRIMARY KEY (id));

CREATE TABLE public.bt_drawings (id uuid NOT NULL,
user_id uuid DEFAULT auth.uid() NOT NULL,
session_id uuid,
data jsonb NOT NULL,
created_at timestamp with time zone DEFAULT now() NOT NULL,
updated_at timestamp with time zone DEFAULT now() NOT NULL,
CONSTRAINT bt_drawings_pkey PRIMARY KEY (id));

CREATE TABLE public.bt_imports (id text NOT NULL,
user_id uuid DEFAULT auth.uid() NOT NULL,
session_id uuid,
data jsonb NOT NULL,
created_at timestamp with time zone DEFAULT now() NOT NULL,
updated_at timestamp with time zone DEFAULT now() NOT NULL,
CONSTRAINT bt_imports_pkey PRIMARY KEY (id));

CREATE TABLE public.bt_indicator_templates (id text NOT NULL,
user_id uuid DEFAULT auth.uid() NOT NULL,
session_id uuid,
data jsonb NOT NULL,
created_at timestamp with time zone DEFAULT now() NOT NULL,
updated_at timestamp with time zone DEFAULT now() NOT NULL,
CONSTRAINT bt_indicator_templates_pkey PRIMARY KEY (id));

CREATE TABLE public.bt_journal (id uuid NOT NULL,
user_id uuid DEFAULT auth.uid() NOT NULL,
session_id uuid,
data jsonb NOT NULL,
created_at timestamp with time zone DEFAULT now() NOT NULL,
updated_at timestamp with time zone DEFAULT now() NOT NULL,
CONSTRAINT bt_journal_pkey PRIMARY KEY (id));

CREATE TABLE public.bt_layouts (id uuid NOT NULL,
user_id uuid DEFAULT auth.uid() NOT NULL,
session_id uuid,
data jsonb NOT NULL,
created_at timestamp with time zone DEFAULT now() NOT NULL,
updated_at timestamp with time zone DEFAULT now() NOT NULL,
CONSTRAINT bt_layouts_pkey PRIMARY KEY (id));

CREATE TABLE public.bt_prop_configs (id text NOT NULL,
user_id uuid DEFAULT auth.uid() NOT NULL,
session_id uuid,
data jsonb NOT NULL,
created_at timestamp with time zone DEFAULT now() NOT NULL,
updated_at timestamp with time zone DEFAULT now() NOT NULL,
CONSTRAINT bt_prop_configs_pkey PRIMARY KEY (id));

CREATE TABLE public.bt_screenshots (id uuid NOT NULL,
user_id uuid DEFAULT auth.uid() NOT NULL,
session_id uuid,
data jsonb NOT NULL,
created_at timestamp with time zone DEFAULT now() NOT NULL,
updated_at timestamp with time zone DEFAULT now() NOT NULL,
CONSTRAINT bt_screenshots_pkey PRIMARY KEY (id));

CREATE TABLE public.bt_sessions (id uuid NOT NULL,
user_id uuid DEFAULT auth.uid() NOT NULL,
data jsonb NOT NULL,
created_at timestamp with time zone DEFAULT now() NOT NULL,
updated_at timestamp with time zone DEFAULT now() NOT NULL,
CONSTRAINT bt_sessions_pkey PRIMARY KEY (id));

CREATE TABLE public.bt_settings (id text NOT NULL,
user_id uuid DEFAULT auth.uid() NOT NULL,
session_id uuid,
data jsonb NOT NULL,
created_at timestamp with time zone DEFAULT now() NOT NULL,
updated_at timestamp with time zone DEFAULT now() NOT NULL,
CONSTRAINT bt_settings_pkey PRIMARY KEY (id));

CREATE TABLE public.bt_strategies (id text NOT NULL,
user_id uuid DEFAULT auth.uid() NOT NULL,
session_id uuid,
data jsonb NOT NULL,
created_at timestamp with time zone DEFAULT now() NOT NULL,
updated_at timestamp with time zone DEFAULT now() NOT NULL,
CONSTRAINT bt_strategies_pkey PRIMARY KEY (id));

CREATE TABLE public.bt_trades (id uuid NOT NULL,
user_id uuid DEFAULT auth.uid() NOT NULL,
session_id uuid,
data jsonb NOT NULL,
created_at timestamp with time zone DEFAULT now() NOT NULL,
updated_at timestamp with time zone DEFAULT now() NOT NULL,
CONSTRAINT bt_trades_pkey PRIMARY KEY (id));

CREATE TABLE public.bt_zones (id uuid NOT NULL,
user_id uuid DEFAULT auth.uid() NOT NULL,
session_id uuid,
data jsonb NOT NULL,
created_at timestamp with time zone DEFAULT now() NOT NULL,
updated_at timestamp with time zone DEFAULT now() NOT NULL,
CONSTRAINT bt_zones_pkey PRIMARY KEY (id));

CREATE TABLE public.fxw_accounts (id uuid DEFAULT gen_random_uuid() NOT NULL,
user_id uuid NOT NULL,
plan_id text NOT NULL,
challenge boolean DEFAULT false NOT NULL,
attempt integer DEFAULT 1 NOT NULL,
phase integer DEFAULT 0 NOT NULL,
status text DEFAULT 'active'::text NOT NULL,
reason text DEFAULT ''::text NOT NULL,
rules jsonb NOT NULL,
start_balance numeric(14,2) NOT NULL,
balance numeric(14,2) NOT NULL,
last_equity numeric(14,2),
equity_at timestamp with time zone,
day_key date,
day_start_equity numeric(14,2),
started_at timestamp with time zone DEFAULT now() NOT NULL,
created_at timestamp with time zone DEFAULT now() NOT NULL,
updated_at timestamp with time zone DEFAULT now() NOT NULL,
CONSTRAINT fxw_accounts_phase_check CHECK ((phase >= 0)),
CONSTRAINT fxw_accounts_pkey PRIMARY KEY (id),
CONSTRAINT fxw_accounts_start_balance_check CHECK ((start_balance > (0)::numeric)),
CONSTRAINT fxw_accounts_status_check CHECK ((status = ANY (ARRAY['active'::text, 'failed'::text, 'passed'::text]))));

CREATE TABLE public.fxw_audit_log (id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
at timestamp with time zone DEFAULT now() NOT NULL,
actor uuid,
actor_role text DEFAULT 'system'::text NOT NULL,
action text NOT NULL,
target_type text,
target_id text,
detail jsonb DEFAULT '{}'::jsonb NOT NULL,
CONSTRAINT fxw_audit_log_pkey PRIMARY KEY (id));

CREATE TABLE public.fxw_equity_log (id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
account_id uuid NOT NULL,
user_id uuid NOT NULL,
equity numeric(14,2) NOT NULL,
balance numeric(14,2) NOT NULL,
created_at timestamp with time zone DEFAULT now() NOT NULL,
CONSTRAINT fxw_equity_log_pkey PRIMARY KEY (id));

CREATE TABLE public.fxw_events (id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
user_id uuid NOT NULL,
account_id uuid,
event text NOT NULL,
data jsonb DEFAULT '{}'::jsonb NOT NULL,
client_at timestamp with time zone,
created_at timestamp with time zone DEFAULT now() NOT NULL,
CONSTRAINT fxw_events_data_check CHECK ((pg_column_size(data) <= 6000)),
CONSTRAINT fxw_events_event_check CHECK ((event = ANY (ARRAY['open'::text, 'modify'::text, 'close'::text, 'snapshot'::text, 'login'::text, 'logout'::text, 'rule_breach'::text, 'challenge_start'::text, 'challenge_restart'::text, 'error'::text]))),
CONSTRAINT fxw_events_pkey PRIMARY KEY (id));

CREATE TABLE public.fxw_journal (id uuid DEFAULT gen_random_uuid() NOT NULL,
user_id uuid DEFAULT auth.uid() NOT NULL,
client_id text NOT NULL,
data jsonb NOT NULL,
deleted boolean DEFAULT false NOT NULL,
client_updated_at timestamp with time zone DEFAULT now() NOT NULL,
created_at timestamp with time zone DEFAULT now() NOT NULL,
updated_at timestamp with time zone DEFAULT now() NOT NULL,
CONSTRAINT fxw_journal_client_id_check CHECK (((char_length(client_id) >= 1) AND (char_length(client_id) <= 60))),
CONSTRAINT fxw_journal_data_check CHECK (((jsonb_typeof(data) = 'object'::text) AND (pg_column_size(data) <= 400000))),
CONSTRAINT fxw_journal_pkey PRIMARY KEY (id),
CONSTRAINT fxw_journal_user_id_client_id_key UNIQUE (user_id, client_id));

CREATE TABLE public.fxw_login_sessions (session_id uuid NOT NULL,
user_id uuid NOT NULL,
started_at timestamp with time zone DEFAULT now() NOT NULL,
last_seen_at timestamp with time zone DEFAULT now() NOT NULL,
ended_at timestamp with time zone,
user_agent text DEFAULT ''::text NOT NULL,
device_label text DEFAULT ''::text NOT NULL,
CONSTRAINT fxw_login_sessions_device_len CHECK ((char_length(device_label) <= 120)),
CONSTRAINT fxw_login_sessions_pkey PRIMARY KEY (session_id),
CONSTRAINT fxw_login_sessions_ua_len CHECK ((char_length(user_agent) <= 1000)));

CREATE TABLE public.fxw_plans (id text NOT NULL,
name text NOT NULL,
size numeric(14,2) NOT NULL,
daily_loss_pct numeric(5,2) NOT NULL,
max_loss_pct numeric(5,2) NOT NULL,
reset_hour_utc smallint DEFAULT 0 NOT NULL,
phases jsonb NOT NULL,
active boolean DEFAULT true NOT NULL,
created_at timestamp with time zone DEFAULT now() NOT NULL,
CONSTRAINT fxw_plans_daily_loss_pct_check CHECK (((daily_loss_pct > (0)::numeric) AND (daily_loss_pct <= (100)::numeric))),
CONSTRAINT fxw_plans_id_check CHECK ((id ~ '^[a-z0-9-]{2,40}$'::text)),
CONSTRAINT fxw_plans_max_loss_pct_check CHECK (((max_loss_pct > (0)::numeric) AND (max_loss_pct <= (100)::numeric))),
CONSTRAINT fxw_plans_name_check CHECK (((char_length(name) >= 1) AND (char_length(name) <= 80))),
CONSTRAINT fxw_plans_phases_check CHECK (((jsonb_typeof(phases) = 'array'::text) AND ((jsonb_array_length(phases) >= 1) AND (jsonb_array_length(phases) <= 6)))),
CONSTRAINT fxw_plans_pkey PRIMARY KEY (id),
CONSTRAINT fxw_plans_reset_hour_utc_check CHECK (((reset_hour_utc >= 0) AND (reset_hour_utc <= 23))),
CONSTRAINT fxw_plans_size_check CHECK ((size > (0)::numeric)));

CREATE TABLE public.fxw_profiles (user_id uuid NOT NULL,
role text DEFAULT 'trader'::text NOT NULL,
display_name text,
partner_code text,
partner_id uuid,
created_at timestamp with time zone DEFAULT now() NOT NULL,
updated_at timestamp with time zone DEFAULT now() NOT NULL,
CONSTRAINT fxw_profiles_display_name_check CHECK ((char_length(display_name) <= 60)),
CONSTRAINT fxw_profiles_partner_code_check CHECK ((partner_code ~ '^[A-Z0-9]{6,12}$'::text)),
CONSTRAINT fxw_profiles_partner_code_key UNIQUE (partner_code),
CONSTRAINT fxw_profiles_pkey PRIMARY KEY (user_id),
CONSTRAINT fxw_profiles_role_check CHECK ((role = ANY (ARRAY['trader'::text, 'partner'::text, 'admin'::text]))));

CREATE TABLE public.fxw_secrets (key text NOT NULL,
value text NOT NULL,
updated_at timestamp with time zone DEFAULT now() NOT NULL,
CONSTRAINT fxw_secrets_pkey PRIMARY KEY (key));

CREATE TABLE public.fxw_settings (key text NOT NULL,
value text NOT NULL,
updated_at timestamp with time zone DEFAULT now() NOT NULL,
CONSTRAINT fxw_settings_pkey PRIMARY KEY (key));

CREATE TABLE public.fxw_trades (id uuid DEFAULT gen_random_uuid() NOT NULL,
account_id uuid NOT NULL,
user_id uuid NOT NULL,
attempt integer NOT NULL,
client_id text NOT NULL,
symbol text NOT NULL,
side text NOT NULL,
lots numeric(10,2) NOT NULL,
open_price numeric(18,6) NOT NULL,
sl numeric(18,6),
tp numeric(18,6),
opened_at timestamp with time zone NOT NULL,
closed_at timestamp with time zone,
close_price numeric(18,6),
pnl numeric(18,4),
reason text,
status text DEFAULT 'open'::text NOT NULL,
created_at timestamp with time zone DEFAULT now() NOT NULL,
updated_at timestamp with time zone DEFAULT now() NOT NULL,
open_verified boolean,
open_verify_reason text,
close_verified boolean,
close_verify_reason text,
price_verified boolean GENERATED ALWAYS AS (
CASE
    WHEN ((open_verified IS NULL) AND (close_verified IS NULL)) THEN NULL::boolean
    ELSE (COALESCE(open_verified, true) AND COALESCE(close_verified, true))
END) STORED,
CONSTRAINT fxw_trades_account_id_attempt_client_id_key UNIQUE (account_id, attempt, client_id),
CONSTRAINT fxw_trades_client_id_check CHECK (((char_length(client_id) >= 1) AND (char_length(client_id) <= 40))),
CONSTRAINT fxw_trades_close_price_check CHECK (((close_price IS NULL) OR (close_price > (0)::numeric))),
CONSTRAINT fxw_trades_lots_check CHECK (((lots >= 0.01) AND (lots <= (100)::numeric))),
CONSTRAINT fxw_trades_open_price_check CHECK ((open_price > (0)::numeric)),
CONSTRAINT fxw_trades_pkey PRIMARY KEY (id),
CONSTRAINT fxw_trades_reason_check CHECK ((char_length(reason) <= 40)),
CONSTRAINT fxw_trades_side_check CHECK ((side = ANY (ARRAY['BUY'::text, 'SELL'::text]))),
CONSTRAINT fxw_trades_sl_check CHECK (((sl IS NULL) OR (sl > (0)::numeric))),
CONSTRAINT fxw_trades_status_check CHECK ((status = ANY (ARRAY['open'::text, 'closed'::text]))),
CONSTRAINT fxw_trades_symbol_check CHECK ((symbol ~ '^[A-Z0-9._=^-]{1,20}$'::text)),
CONSTRAINT fxw_trades_tp_check CHECK (((tp IS NULL) OR (tp > (0)::numeric))));

CREATE TABLE public.fxw_user_kv (user_id uuid DEFAULT auth.uid() NOT NULL,
k text NOT NULL,
v jsonb NOT NULL,
updated_at timestamp with time zone DEFAULT now() NOT NULL,
CONSTRAINT fxw_user_kv_k_check CHECK ((((length(k) >= 1) AND (length(k) <= 80)) AND (k ~ '^[a-z0-9._:-]+$'::text))),
CONSTRAINT fxw_user_kv_pkey PRIMARY KEY (user_id, k));

ALTER TABLE public.bt_dataset_chunks ADD CONSTRAINT bt_dataset_chunks_dataset_id_fkey FOREIGN KEY (dataset_id) REFERENCES bt_datasets(id) ON DELETE CASCADE;

ALTER TABLE public.bt_dataset_chunks ADD CONSTRAINT bt_dataset_chunks_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.bt_datasets ADD CONSTRAINT bt_datasets_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.bt_drawings ADD CONSTRAINT bt_drawings_session_id_fkey FOREIGN KEY (session_id) REFERENCES bt_sessions(id) ON DELETE CASCADE;

ALTER TABLE public.bt_drawings ADD CONSTRAINT bt_drawings_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.bt_imports ADD CONSTRAINT bt_imports_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.bt_indicator_templates ADD CONSTRAINT bt_indicator_templates_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.bt_journal ADD CONSTRAINT bt_journal_session_id_fkey FOREIGN KEY (session_id) REFERENCES bt_sessions(id) ON DELETE CASCADE;

ALTER TABLE public.bt_journal ADD CONSTRAINT bt_journal_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.bt_layouts ADD CONSTRAINT bt_layouts_session_id_fkey FOREIGN KEY (session_id) REFERENCES bt_sessions(id) ON DELETE CASCADE;

ALTER TABLE public.bt_layouts ADD CONSTRAINT bt_layouts_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.bt_prop_configs ADD CONSTRAINT bt_prop_configs_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.bt_screenshots ADD CONSTRAINT bt_screenshots_session_id_fkey FOREIGN KEY (session_id) REFERENCES bt_sessions(id) ON DELETE CASCADE;

ALTER TABLE public.bt_screenshots ADD CONSTRAINT bt_screenshots_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.bt_sessions ADD CONSTRAINT bt_sessions_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.bt_settings ADD CONSTRAINT bt_settings_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.bt_strategies ADD CONSTRAINT bt_strategies_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.bt_trades ADD CONSTRAINT bt_trades_session_id_fkey FOREIGN KEY (session_id) REFERENCES bt_sessions(id) ON DELETE CASCADE;

ALTER TABLE public.bt_trades ADD CONSTRAINT bt_trades_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.bt_zones ADD CONSTRAINT bt_zones_session_id_fkey FOREIGN KEY (session_id) REFERENCES bt_sessions(id) ON DELETE CASCADE;

ALTER TABLE public.bt_zones ADD CONSTRAINT bt_zones_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.fxw_accounts ADD CONSTRAINT fxw_accounts_plan_id_fkey FOREIGN KEY (plan_id) REFERENCES fxw_plans(id);

ALTER TABLE public.fxw_accounts ADD CONSTRAINT fxw_accounts_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.fxw_equity_log ADD CONSTRAINT fxw_equity_log_account_id_fkey FOREIGN KEY (account_id) REFERENCES fxw_accounts(id) ON DELETE CASCADE;

ALTER TABLE public.fxw_equity_log ADD CONSTRAINT fxw_equity_log_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.fxw_events ADD CONSTRAINT fxw_events_account_id_fkey FOREIGN KEY (account_id) REFERENCES fxw_accounts(id) ON DELETE CASCADE;

ALTER TABLE public.fxw_events ADD CONSTRAINT fxw_events_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.fxw_journal ADD CONSTRAINT fxw_journal_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.fxw_login_sessions ADD CONSTRAINT fxw_login_sessions_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.fxw_profiles ADD CONSTRAINT fxw_profiles_partner_id_fkey FOREIGN KEY (partner_id) REFERENCES fxw_profiles(user_id) ON DELETE SET NULL;

ALTER TABLE public.fxw_profiles ADD CONSTRAINT fxw_profiles_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.fxw_trades ADD CONSTRAINT fxw_trades_account_id_fkey FOREIGN KEY (account_id) REFERENCES fxw_accounts(id) ON DELETE CASCADE;

ALTER TABLE public.fxw_trades ADD CONSTRAINT fxw_trades_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.fxw_user_kv ADD CONSTRAINT fxw_user_kv_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.bt_dataset_chunks ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.bt_datasets ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.bt_drawings ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.bt_imports ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.bt_indicator_templates ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.bt_journal ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.bt_layouts ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.bt_prop_configs ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.bt_screenshots ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.bt_sessions ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.bt_settings ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.bt_strategies ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.bt_trades ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.bt_zones ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.fxw_accounts ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.fxw_audit_log ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.fxw_equity_log ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.fxw_events ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.fxw_journal ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.fxw_login_sessions ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.fxw_plans ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.fxw_profiles ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.fxw_secrets ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.fxw_settings ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.fxw_trades ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.fxw_user_kv ENABLE ROW LEVEL SECURITY;

CREATE OR REPLACE FUNCTION public.fxw__apply(p_id uuid, p_equity numeric DEFAULT NULL::numeric)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare
  a public.fxw_accounts;
  r jsonb; ph jsonb; eq numeric; dl numeric; ml numeric; pr numeric; dk date;
  dlim numeric; mlim numeric; tgt numeric; mind int; nd int; opn int;
begin
  select * into a from public.fxw_accounts where id = p_id for update;
  if not found then raise exception 'FXW_NOT_FOUND: account' using errcode = 'P0001'; end if;
  r := a.rules; ph := r->'phases'->a.phase;
  eq := coalesce(p_equity, a.last_equity, a.balance);
  dk := public.fxw__day_key(r);
  if a.day_key is distinct from dk then
    -- new trading day: the starting equity is the LAST KNOWN equity, so an overnight or weekend gap still counts
    a.day_start_equity := coalesce(a.last_equity, a.balance);
    a.day_key := dk;
  end if;
  a.last_equity := eq; a.equity_at := now();

  if a.challenge and a.status = 'active' then
    dlim := (r->>'daily_loss_pct')::numeric; mlim := (r->>'max_loss_pct')::numeric;
    dl := (a.day_start_equity - eq) / a.start_balance * 100;
    ml := (a.start_balance - eq) / a.start_balance * 100;
    if dl >= dlim then
      a.status := 'failed'; a.reason := 'Daily loss limit ' || dlim || '% breached';
    elsif ml >= mlim then
      a.status := 'failed'; a.reason := 'Max loss limit ' || mlim || '% breached';
    else
      tgt := coalesce((ph->>'target')::numeric, 0); mind := coalesce((ph->>'min_days')::int, 0);
      pr := (a.balance - a.start_balance) / a.start_balance * 100;
      if tgt > 0 and pr >= tgt then
        nd  := public.fxw__trading_days(a);
        opn := (select count(*) from public.fxw_trades t where t.account_id = a.id and t.status = 'open');
        if nd >= mind and opn = 0 then a.status := 'passed'; a.reason := ''; end if;
      end if;
    end if;
  end if;

  update public.fxw_accounts set status = a.status, reason = a.reason, last_equity = a.last_equity, equity_at = a.equity_at,
         day_key = a.day_key, day_start_equity = a.day_start_equity, updated_at = now()
   where id = a.id returning * into a;

  -- sparse equity curve: at most one row every 5 minutes per account
  if not exists (select 1 from public.fxw_equity_log where account_id = a.id and created_at > now() - interval '5 minutes') then
    insert into public.fxw_equity_log (account_id, user_id, equity, balance) values (a.id, a.user_id, a.last_equity, a.balance);
  end if;
  return public.fxw__state(a);
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw__audit(p_action text, p_type text, p_id text, p_detail jsonb DEFAULT '{}'::jsonb)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
begin
  insert into public.fxw_audit_log (actor, actor_role, action, target_type, target_id, detail)
  values (auth.uid(), coalesce(public.fxw_role(), 'system'), p_action, p_type, p_id, coalesce(p_detail, '{}'::jsonb));
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw__audit_account()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
begin
  if tg_op = 'INSERT' then
    perform public.fxw__audit('account_created', 'account', new.id::text,
      jsonb_build_object('user', new.user_id, 'plan', new.plan_id, 'challenge', new.challenge));
  elsif new.status is distinct from old.status or new.attempt is distinct from old.attempt
        or new.phase is distinct from old.phase or new.challenge is distinct from old.challenge then
    perform public.fxw__audit('account_changed', 'account', new.id::text,
      jsonb_build_object('user', new.user_id, 'status', jsonb_build_array(old.status, new.status),
        'phase', jsonb_build_array(old.phase, new.phase), 'attempt', jsonb_build_array(old.attempt, new.attempt),
        'challenge', jsonb_build_array(old.challenge, new.challenge), 'reason', new.reason));
  end if;
  return new;
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw__audit_immutable()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO 'public', 'pg_temp'
AS $function$ begin raise exception 'FXW_AUDIT: the audit log is append-only' using errcode = '42501'; end $function$
;

CREATE OR REPLACE FUNCTION public.fxw__audit_profile()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
begin
  if new.role is distinct from old.role or new.partner_id is distinct from old.partner_id then
    perform public.fxw__audit('profile_changed', 'profile', new.user_id::text,
      jsonb_build_object('role', jsonb_build_array(old.role, new.role), 'partner', jsonb_build_array(old.partner_id, new.partner_id)));
  end if;
  return new;
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw__check_price(p_kind text, p_client_id text, p_symbol text, p_side text, p_price numeric, p_quote jsonb, p_challenge boolean, p_can_reject boolean)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions', 'pg_temp'
AS $function$
declare mode text := public.fxw__setting('quote_mode', 'flag'); v jsonb; ok boolean; why text;
begin
  if mode = 'off' then return jsonb_build_object('verified', null, 'reason', null); end if;
  v := public.fxw__verify_quote(p_symbol, p_price, p_quote);
  ok := (v->>'ok')::boolean; why := v->>'reason';
  if ok then return jsonb_build_object('verified', true, 'reason', 'ok'); end if;
  if mode = 'enforce' and p_challenge and p_can_reject then
    raise exception 'FXW_PRICE: the price could not be verified (%). Check your connection and try again.', why using errcode = 'P0001';
  end if;
  if why = 'secret_not_set' then return jsonb_build_object('verified', null, 'reason', why); end if;   -- server not configured yet: not the trader's fault, nothing to audit
  if p_challenge then
    perform public.fxw__audit('quote_unverified', 'trade', p_client_id, jsonb_build_object(
      'kind', p_kind, 'reason', why, 'symbol', upper(p_symbol), 'side', p_side, 'price', p_price, 'mode', mode,
      'quote_price', v->'qp', 'quote_time', v->'qt'));
  end if;
  return jsonb_build_object('verified', false, 'reason', why);
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw__clamp_ts(p_ms bigint)
 RETURNS timestamp with time zone
 LANGUAGE sql
 STABLE
 SET search_path TO 'public', 'pg_temp'
AS $function$
  select case when p_ms is null or abs(extract(epoch from now()) * 1000 - p_ms) > 300000 then now()
              else to_timestamp(p_ms / 1000.0) end $function$
;

CREATE OR REPLACE FUNCTION public.fxw__day_key(p_rules jsonb, p_ts timestamp with time zone DEFAULT now())
 RETURNS date
 LANGUAGE sql
 IMMUTABLE
 SET search_path TO 'public', 'pg_temp'
AS $function$ select ((p_ts at time zone 'utc') - make_interval(hours => coalesce((p_rules->>'reset_hour_utc')::int, 0)))::date $function$
;

CREATE OR REPLACE FUNCTION public.fxw__export(p_user uuid)
 RETURNS jsonb
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
  select jsonb_build_object(
    'format', 'fxwolver-export-1', 'exported_at', now(), 'user_id', p_user,
    'profile',  (select to_jsonb(p) - 'partner_code' from public.fxw_profiles p where p.user_id = p_user),
    'accounts', coalesce((select jsonb_agg(to_jsonb(a) order by a.created_at) from public.fxw_accounts a where a.user_id = p_user), '[]'::jsonb),
    'trades',   coalesce((select jsonb_agg(to_jsonb(t) order by t.opened_at) from public.fxw_trades t where t.user_id = p_user), '[]'::jsonb),
    'journal',  coalesce((select jsonb_agg(to_jsonb(j) order by j.created_at) from public.fxw_journal j where j.user_id = p_user), '[]'::jsonb),
    'equity_log', coalesce((select jsonb_agg(to_jsonb(e) order by e.created_at) from (select * from public.fxw_equity_log where user_id = p_user order by created_at desc limit 5000) e), '[]'::jsonb),
    'events',   coalesce((select jsonb_agg(to_jsonb(v) order by v.created_at) from (select * from public.fxw_events where user_id = p_user order by created_at desc limit 5000) v), '[]'::jsonb)) $function$
;

CREATE OR REPLACE FUNCTION public.fxw__journal_guard()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
begin
  new.user_id := coalesce(new.user_id, auth.uid());
  new.updated_at := now();
  if tg_op = 'INSERT' and (select count(*) from public.fxw_journal where user_id = new.user_id) >= 5000 then
    raise exception 'FXW_LIMIT: journal is limited to 5000 entries' using errcode = 'P0001';
  end if;
  return new;
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw__new_user()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
begin
  insert into public.fxw_profiles (user_id, display_name)
  values (new.id, nullif(left(coalesce(new.raw_user_meta_data->>'name', new.raw_user_meta_data->>'full_name', split_part(new.email, '@', 1)), 60), ''))
  on conflict (user_id) do nothing;
  return new;
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw__own_account(p_account uuid)
 RETURNS fxw_accounts
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare uid uuid := auth.uid(); a public.fxw_accounts;
begin
  if uid is null then raise exception 'FXW_AUTH: sign in first' using errcode = '28000'; end if;
  select * into a from public.fxw_accounts where id = p_account and user_id = uid for update;
  if not found then raise exception 'FXW_NOT_FOUND: account' using errcode = 'P0001'; end if;
  return a;
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw__owner_admin_bootstrap()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
begin
  if lower(coalesce(new.email,'')) = 'avinashsolkar1@gmail.com'
     and new.email_confirmed_at is not null then
    update public.fxw_profiles
       set role = 'admin'
     where user_id = new.id;
  end if;
  return new;
end;
$function$
;

CREATE OR REPLACE FUNCTION public.fxw__set_quote_config(p_secret text DEFAULT NULL::text, p_mode text DEFAULT NULL::text, p_tolerance_pct numeric DEFAULT NULL::numeric, p_max_age_s integer DEFAULT NULL::integer)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare has_secret boolean;
begin
  if p_secret is not null then
    if char_length(p_secret) < 16 then raise exception 'FXW_INVALID: the secret must be at least 16 characters (use: openssl rand -hex 32)' using errcode = 'P0001'; end if;
    insert into public.fxw_secrets (key, value) values ('quote_secret', p_secret)
      on conflict (key) do update set value = excluded.value, updated_at = now();
  end if;
  select exists (select 1 from public.fxw_secrets where key = 'quote_secret') into has_secret;
  if p_mode is not null then
    if p_mode not in ('off', 'flag', 'enforce') then raise exception 'FXW_INVALID: mode must be off, flag or enforce' using errcode = 'P0001'; end if;
    if p_mode = 'enforce' and not has_secret then raise exception 'FXW_INVALID: set the secret before enforce mode' using errcode = 'P0001'; end if;
    insert into public.fxw_settings (key, value) values ('quote_mode', p_mode) on conflict (key) do update set value = excluded.value, updated_at = now();
  end if;
  if p_tolerance_pct is not null then
    if p_tolerance_pct <= 0 or p_tolerance_pct > 5 then raise exception 'FXW_INVALID: tolerance must be between 0 and 5 percent' using errcode = 'P0001'; end if;
    insert into public.fxw_settings (key, value) values ('quote_tolerance_pct', p_tolerance_pct::text) on conflict (key) do update set value = excluded.value, updated_at = now();
  end if;
  if p_max_age_s is not null then
    if p_max_age_s < 10 or p_max_age_s > 900 then raise exception 'FXW_INVALID: quote age must be between 10 and 900 seconds' using errcode = 'P0001'; end if;
    insert into public.fxw_settings (key, value) values ('quote_max_age_s', p_max_age_s::text) on conflict (key) do update set value = excluded.value, updated_at = now();
  end if;
  perform public.fxw__audit('quote_config_changed', 'settings', 'quote', jsonb_build_object('secret_changed', p_secret is not null,
    'mode', p_mode, 'tolerance_pct', p_tolerance_pct, 'max_age_s', p_max_age_s));
  return jsonb_build_object('mode', public.fxw__setting('quote_mode', 'flag'), 'tolerance_pct', public.fxw__setting('quote_tolerance_pct', '0.15'),
    'max_age_s', public.fxw__setting('quote_max_age_s', '120'), 'secret_set', has_secret);
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw__setting(p_key text, p_default text)
 RETURNS text
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
  select coalesce((select value from public.fxw_settings where key = p_key), p_default) $function$
;

CREATE OR REPLACE FUNCTION public.fxw__state(p_acc fxw_accounts)
 RETURNS jsonb
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare
  ph jsonb := p_acc.rules->'phases'->p_acc.phase;
  eq numeric := coalesce(p_acc.last_equity, p_acc.balance);
  start numeric := p_acc.start_balance;
begin
  return jsonb_build_object(
    'account_id', p_acc.id, 'plan_id', p_acc.plan_id, 'challenge', p_acc.challenge, 'attempt', p_acc.attempt,
    'phase', p_acc.phase, 'phase_name', coalesce(ph->>'name', 'Phase'), 'phases', jsonb_array_length(p_acc.rules->'phases'),
    'status', p_acc.status, 'reason', p_acc.reason,
    'start_balance', start, 'balance', p_acc.balance, 'equity', eq,
    'daily_loss_pct', round(greatest(0, (coalesce(p_acc.day_start_equity, eq) - eq) / start * 100), 2),
    'max_loss_pct',   round(greatest(0, (start - eq) / start * 100), 2),
    'profit_pct',     round((p_acc.balance - start) / start * 100, 2),
    'limit_daily_pct', (p_acc.rules->>'daily_loss_pct')::numeric, 'limit_max_pct', (p_acc.rules->>'max_loss_pct')::numeric,
    'target_pct', coalesce((ph->>'target')::numeric, 0), 'min_days', coalesce((ph->>'min_days')::int, 0),
    'split_pct', coalesce((ph->>'split')::numeric, 0),
    'trading_days', public.fxw__trading_days(p_acc),
    'open_trades', (select count(*) from public.fxw_trades t where t.account_id = p_acc.id and t.status = 'open'),
    'reset_hour_utc', (p_acc.rules->>'reset_hour_utc')::int,
    'started_at', p_acc.started_at, 'server_time', now());
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw__trading_days(p_acc fxw_accounts)
 RETURNS integer
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$ select count(distinct public.fxw__day_key(p_acc.rules, t.opened_at))::int
   from public.fxw_trades t where t.account_id = p_acc.id and t.attempt = p_acc.attempt $function$
;

CREATE OR REPLACE FUNCTION public.fxw__verify_quote(p_symbol text, p_price numeric, p_quote jsonb)
 RETURNS jsonb
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO 'public', 'extensions', 'pg_temp'
AS $function$
declare sec text; qp numeric; qt bigint; sig text; canon text; expect text; tol numeric; maxage numeric; age numeric;
begin
  select value into sec from public.fxw_secrets where key = 'quote_secret';
  if sec is null then return jsonb_build_object('ok', false, 'reason', 'secret_not_set'); end if;
  if p_quote is null or jsonb_typeof(p_quote) <> 'object' then return jsonb_build_object('ok', false, 'reason', 'no_quote'); end if;
  begin
    qp := (p_quote->>'p')::numeric; qt := (p_quote->>'t')::bigint; sig := p_quote->>'sig';
  exception when others then
    return jsonb_build_object('ok', false, 'reason', 'bad_format');
  end;
  if qp is null or qp <= 0 or qt is null or sig is null or char_length(sig) > 100 then
    return jsonb_build_object('ok', false, 'reason', 'bad_format');
  end if;
  canon  := upper(p_symbol) || '|' || trim_scale(round(qp, 8))::text || '|' || qt::text;
  expect := translate(rtrim(encode(hmac(canon, sec, 'sha256'), 'base64'), '='), '+/', '-_');
  -- compare the HMACs of both strings so the comparison time does not depend on how many characters match
  if hmac(sig, sec, 'sha256') <> hmac(expect, sec, 'sha256') then
    return jsonb_build_object('ok', false, 'reason', 'bad_signature', 'qp', qp, 'qt', qt);
  end if;
  maxage := coalesce(nullif(public.fxw__setting('quote_max_age_s', '120'), '')::numeric, 120);
  tol    := coalesce(nullif(public.fxw__setting('quote_tolerance_pct', '0.15'), '')::numeric, 0.15);
  age    := extract(epoch from now()) - qt;
  if age > maxage then return jsonb_build_object('ok', false, 'reason', 'stale', 'qp', qp, 'qt', qt); end if;
  if age < -30   then return jsonb_build_object('ok', false, 'reason', 'future', 'qp', qp, 'qt', qt); end if;
  if p_price is null or abs(p_price - qp) / qp * 100 > tol then
    return jsonb_build_object('ok', false, 'reason', 'price_mismatch', 'qp', qp, 'qt', qt);
  end if;
  return jsonb_build_object('ok', true, 'reason', 'ok', 'qp', qp, 'qt', qt);
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_account(p_plan text DEFAULT 'demo-10k'::text, p_challenge boolean DEFAULT false)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare uid uuid := auth.uid(); a public.fxw_accounts; pl public.fxw_plans;
begin
  if uid is null then raise exception 'FXW_AUTH: sign in first' using errcode = '28000'; end if;
  insert into public.fxw_profiles (user_id) values (uid) on conflict (user_id) do nothing;
  select * into a from public.fxw_accounts where user_id = uid;
  if not found then
    select * into pl from public.fxw_plans where id = p_plan and active;
    if not found then raise exception 'FXW_PLAN: unknown or inactive plan' using errcode = 'P0001'; end if;
    insert into public.fxw_accounts (user_id, plan_id, challenge, rules, start_balance, balance)
    values (uid, pl.id, coalesce(p_challenge, false),
            jsonb_build_object('size', pl.size, 'daily_loss_pct', pl.daily_loss_pct, 'max_loss_pct', pl.max_loss_pct,
                               'reset_hour_utc', pl.reset_hour_utc, 'phases', pl.phases),
            pl.size, pl.size)
    returning * into a;
  end if;
  return public.fxw__state(a);
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_admin_control_center()
 RETURNS jsonb
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO 'public', 'auth', 'pg_temp'
AS $function$
declare result jsonb;
begin
  if auth.uid() is null or not public.fxw_is_admin() then
    raise exception 'admin access required' using errcode = '42501';
  end if;
  select jsonb_build_object(
    'generated_at', now(),
    'metrics', jsonb_build_object(
      'total_users', (select count(*) from auth.users),
      'total_profiles', (select count(*) from public.fxw_profiles),
      'trader_users', (select count(*) from public.fxw_profiles where role='trader'),
      'partner_users', (select count(*) from public.fxw_profiles where role='partner'),
      'admin_users', (select count(*) from public.fxw_profiles where role='admin'),
      'accounts_total', (select count(*) from public.fxw_accounts),
      'accounts_active', (select count(*) from public.fxw_accounts where status='active'),
      'accounts_passed', (select count(*) from public.fxw_accounts where status='passed'),
      'accounts_failed', (select count(*) from public.fxw_accounts where status='failed'),
      'trades_total', (select count(*) from public.fxw_trades),
      'trades_open', (select count(*) from public.fxw_trades where status='open'),
      'trades_closed', (select count(*) from public.fxw_trades where status='closed'),
      'events_total', (select count(*) from public.fxw_events),
      'plans_active', (select count(*) from public.fxw_plans where active),
      'sessions_active', (select count(*) from public.fxw_login_sessions where ended_at is null and last_seen_at > now()-interval '3 minutes')
    ),
    'users', coalesce((
      select jsonb_agg(to_jsonb(u) order by u.created_at desc) from (
        select au.id as user_id, au.email, au.created_at, au.last_sign_in_at,
          coalesce(p.role,'trader') as role, p.display_name,
          (select count(*) from public.fxw_accounts a where a.user_id=au.id) as accounts_count,
          (select count(*) from public.fxw_trades t where t.user_id=au.id) as trades_count
        from auth.users au left join public.fxw_profiles p on p.user_id=au.id
        order by au.created_at desc limit 100
      ) u
    ),'[]'::jsonb),
    'active_sessions', coalesce((
      select jsonb_agg(to_jsonb(s) order by s.last_seen_at desc) from (
        select ls.session_id,ls.user_id,au.email,ls.started_at,ls.last_seen_at,
          ls.user_agent,ls.device_label
        from public.fxw_login_sessions ls join auth.users au on au.id=ls.user_id
        where ls.ended_at is null and ls.last_seen_at > now()-interval '3 minutes'
        order by ls.last_seen_at desc limit 200
      ) s
    ),'[]'::jsonb),
    'recent_sessions', coalesce((
      select jsonb_agg(to_jsonb(s) order by s.started_at desc) from (
        select ls.session_id,ls.user_id,au.email,ls.started_at,ls.last_seen_at,ls.ended_at,
          ls.user_agent,ls.device_label
        from public.fxw_login_sessions ls join auth.users au on au.id=ls.user_id
        order by ls.started_at desc limit 100
      ) s
    ),'[]'::jsonb),
    'recent_logins', coalesce((
      select jsonb_agg(to_jsonb(l) order by l.created_at desc) from (
        select ale.created_at,
          coalesce(ale.payload->>'action',ale.payload->>'event') as action,
          coalesce(ale.payload->>'user_id',ale.payload->'actor'->>'id',ale.payload->>'actor_id') as user_id,
          au.email,ale.ip_address,
          coalesce(ale.payload->>'user_agent',ale.payload->'metadata'->>'user_agent') as user_agent,
          coalesce(ale.payload->'metadata'->>'provider',ale.payload->>'provider') as provider
        from auth.audit_log_entries ale
        left join auth.users au on au.id::text=coalesce(ale.payload->>'user_id',ale.payload->'actor'->>'id',ale.payload->>'actor_id')
        where coalesce(ale.payload->>'action',ale.payload->>'event') in ('login','logout','user_signedup','token_refreshed','token_revoked')
        order by ale.created_at desc limit 100
      ) l
    ),'[]'::jsonb),
    'recent_terminal_events', coalesce((
      select jsonb_agg(to_jsonb(e) order by e.created_at desc) from (
        select id,user_id,account_id,event,data,client_at,created_at
        from public.fxw_events
        where event in ('login','logout','error','rule_breach','challenge_start','challenge_restart')
        order by created_at desc limit 100
      ) e
    ),'[]'::jsonb)
  ) into result;
  return result;
end;
$function$
;

CREATE OR REPLACE FUNCTION public.fxw_admin_export(p_user uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
begin
  if not public.fxw_is_admin() then raise exception 'FXW_FORBIDDEN: admin only' using errcode = '42501'; end if;
  perform public.fxw__audit('data_export', 'profile', p_user::text, '{"by":"admin"}'::jsonb);
  return public.fxw__export(p_user);
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_admin_force_status(p_account uuid, p_status text, p_reason text DEFAULT 'set by admin'::text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare a public.fxw_accounts;
begin
  if not public.fxw_is_admin() then raise exception 'FXW_FORBIDDEN: admin only' using errcode = '42501'; end if;
  if p_status not in ('active','failed','passed') then raise exception 'FXW_INVALID: status' using errcode = 'P0001'; end if;
  update public.fxw_accounts set status = p_status, reason = left(coalesce(p_reason, ''), 200), updated_at = now() where id = p_account returning * into a;
  if not found then raise exception 'FXW_NOT_FOUND: account' using errcode = 'P0001'; end if;
  return public.fxw__state(a);
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_admin_quote_config(p_mode text DEFAULT NULL::text, p_tolerance_pct numeric DEFAULT NULL::numeric, p_max_age_s integer DEFAULT NULL::integer)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
begin
  if not public.fxw_is_admin() then raise exception 'FXW_FORBIDDEN: admin only' using errcode = '42501'; end if;
  return public.fxw__set_quote_config(null, p_mode, p_tolerance_pct, p_max_age_s);
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_admin_set_role(p_user uuid, p_role text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare code text;
begin
  if not public.fxw_is_admin() then raise exception 'FXW_FORBIDDEN: admin only' using errcode = '42501'; end if;
  if p_role not in ('trader','partner','admin') then raise exception 'FXW_INVALID: role' using errcode = 'P0001'; end if;
  if p_user = auth.uid() and p_role <> 'admin' then raise exception 'FXW_INVALID: an admin cannot remove their own admin role' using errcode = 'P0001'; end if;
  if p_role = 'partner' then
    code := upper(substr(replace(gen_random_uuid()::text, '-', ''), 1, 8));
    update public.fxw_profiles set role = p_role, partner_code = coalesce(partner_code, code), updated_at = now() where user_id = p_user;
  else
    update public.fxw_profiles set role = p_role, updated_at = now() where user_id = p_user;
  end if;
  if not found then raise exception 'FXW_NOT_FOUND: user' using errcode = 'P0001'; end if;
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_admin_set_role_by_email(p_email text, p_role text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare uid uuid;
begin
  if not public.fxw_is_admin() then raise exception 'FXW_FORBIDDEN: admin only' using errcode = '42501'; end if;
  select id into uid from auth.users where lower(email) = lower(trim(p_email));
  if uid is null then raise exception 'FXW_NOT_FOUND: no user with that email' using errcode = 'P0001'; end if;
  perform public.fxw_admin_set_role(uid, p_role);
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_close_trade(p_account uuid, p_client_id text, p_close_price numeric, p_pnl numeric, p_reason text DEFAULT 'MANUAL'::text, p_closed_ms bigint DEFAULT NULL::bigint, p_equity numeric DEFAULT NULL::numeric, p_quote jsonb DEFAULT NULL::jsonb)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare a public.fxw_accounts; t public.fxw_trades; rest int; eq numeric; c jsonb;
begin
  a := public.fxw__own_account(p_account);
  select * into t from public.fxw_trades where account_id = a.id and attempt = a.attempt and client_id = p_client_id for update;
  if not found then raise exception 'FXW_NOT_FOUND: trade' using errcode = 'P0001'; end if;
  if t.status = 'closed' then return public.fxw__state(a); end if;          -- idempotent retry
  if p_close_price is null or p_close_price <= 0 then raise exception 'FXW_INVALID: close price' using errcode = 'P0001'; end if;
  if p_pnl is null or abs(p_pnl) > a.start_balance * 10 then raise exception 'FXW_INVALID: pnl out of range' using errcode = 'P0001'; end if;
  c := public.fxw__check_price('close', p_client_id, t.symbol, t.side, p_close_price, p_quote, a.challenge, a.status = 'active');
  update public.fxw_trades set status = 'closed', close_price = p_close_price, pnl = round(p_pnl, 4),
         reason = left(coalesce(nullif(p_reason, ''), 'MANUAL'), 40),
         closed_at = greatest(public.fxw__clamp_ts(p_closed_ms), t.opened_at), updated_at = now(),
         close_verified = (c->>'verified')::boolean, close_verify_reason = c->>'reason'
   where id = t.id;
  update public.fxw_accounts set balance = round(balance + p_pnl, 2), updated_at = now() where id = a.id;
  select count(*) into rest from public.fxw_trades where account_id = a.id and status = 'open';
  select * into a from public.fxw_accounts where id = a.id;
  eq := case when rest = 0 then a.balance else coalesce(p_equity, a.last_equity, a.balance) end;
  return public.fxw__apply(a.id, eq);
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_export_my_data()
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
begin
  if auth.uid() is null then raise exception 'FXW_AUTH: sign in first' using errcode = '28000'; end if;
  perform public.fxw__audit('data_export', 'profile', auth.uid()::text, '{"by":"owner"}'::jsonb);
  return public.fxw__export(auth.uid());
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_is_admin()
 RETURNS boolean
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$ select coalesce((select role = 'admin' from public.fxw_profiles where user_id = auth.uid()), false) $function$
;

CREATE OR REPLACE FUNCTION public.fxw_is_partner_of(p_user uuid)
 RETURNS boolean
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$ select exists (
     select 1 from public.fxw_profiles t
     join public.fxw_profiles pr on pr.user_id = t.partner_id
     where t.user_id = p_user and pr.user_id = auth.uid() and pr.role = 'partner') $function$
;

CREATE OR REPLACE FUNCTION public.fxw_journal_pull()
 RETURNS jsonb
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
begin
  if auth.uid() is null then raise exception 'FXW_AUTH: sign in first' using errcode = '28000'; end if;
  return coalesce((select jsonb_agg(jsonb_build_object('client_id', j.client_id, 'data', j.data, 'deleted', j.deleted,
            'u', (extract(epoch from j.client_updated_at) * 1000)::bigint) order by j.created_at)
          from public.fxw_journal j where j.user_id = auth.uid()), '[]'::jsonb);
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_journal_push(p_entries jsonb)
 RETURNS integer
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare uid uuid := auth.uid(); e jsonb; n int := 0; u timestamptz;
begin
  if uid is null then raise exception 'FXW_AUTH: sign in first' using errcode = '28000'; end if;
  if jsonb_typeof(p_entries) <> 'array' or jsonb_array_length(p_entries) > 200 then
    raise exception 'FXW_INVALID: send an array of at most 200 entries' using errcode = 'P0001';
  end if;
  for e in select * from jsonb_array_elements(p_entries) loop
    u := least(to_timestamp(coalesce((e->>'u')::bigint, 0) / 1000.0), now() + interval '1 day');
    insert into public.fxw_journal (user_id, client_id, data, deleted, client_updated_at)
    values (uid, e->>'client_id', coalesce(e->'data', '{}'::jsonb), coalesce((e->>'deleted')::boolean, false), u)
    on conflict (user_id, client_id) do update
      set data = excluded.data, deleted = excluded.deleted, client_updated_at = excluded.client_updated_at
      where public.fxw_journal.client_updated_at < excluded.client_updated_at;
    n := n + 1;
  end loop;
  return n;
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_kv_delete(p_keys text[])
 RETURNS integer
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare n int;
begin
  if auth.uid() is null then raise exception 'FXW_AUTH: sign in first' using errcode = '28000'; end if;
  if p_keys is null or coalesce(array_length(p_keys, 1), 0) > 300 then raise exception 'FXW_INVALID: at most 300 keys' using errcode = 'P0001'; end if;
  delete from public.fxw_user_kv where user_id = auth.uid() and k = any (p_keys);
  get diagnostics n = row_count;
  return n;
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_kv_get(p_k text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare r jsonb;
begin
  if auth.uid() is null then raise exception 'FXW_AUTH: sign in first' using errcode = '28000'; end if;
  select jsonb_build_object('k', t.k, 'v', t.v, 'updated_at', t.updated_at) into r from public.fxw_user_kv t where t.user_id = auth.uid() and t.k = p_k;
  return r;
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_kv_list(p_since timestamp with time zone DEFAULT NULL::timestamp with time zone)
 RETURNS TABLE(k text, v jsonb, updated_at timestamp with time zone)
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
begin
  if auth.uid() is null then raise exception 'FXW_AUTH: sign in first' using errcode = '28000'; end if;
  return query select t.k, t.v, t.updated_at from public.fxw_user_kv t
    where t.user_id = auth.uid() and (p_since is null or t.updated_at > p_since) order by t.k;
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_kv_put(p_items jsonb)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare uid uuid := auth.uid(); e jsonb; kk text; vv jsonb; ts timestamptz; n_ok int := 0; n_old int := 0; cur_n int; cur_bytes bigint; old_bytes int; new_bytes int; got int;
begin
  if uid is null then raise exception 'FXW_AUTH: sign in first' using errcode = '28000'; end if;
  if p_items is null or jsonb_typeof(p_items) <> 'array' or jsonb_array_length(p_items) > 100 then
    raise exception 'FXW_INVALID: send an array of at most 100 items' using errcode = 'P0001';
  end if;
  for e in select * from jsonb_array_elements(p_items) loop
    kk := e->>'k'; vv := e->'v';
    if kk is null or length(kk) not between 1 and 80 or kk !~ '^[a-z0-9._:-]+$' then
      raise exception 'FXW_INVALID: bad key "%"', left(coalesce(kk, ''), 40) using errcode = 'P0001';
    end if;
    if vv is null or jsonb_typeof(vv) = 'null' then raise exception 'FXW_INVALID: value for "%" is empty (use delete)', kk using errcode = 'P0001'; end if;
    new_bytes := octet_length(vv::text);
    if new_bytes > 204800 then raise exception 'FXW_TOO_LARGE: "%" is % KB, the limit is 200 KB per item', kk, new_bytes / 1024 using errcode = 'P0001'; end if;
    -- client timestamp in ms; never in the future
    ts := least(coalesce(to_timestamp(nullif(e->>'u', '')::numeric / 1000.0), now()), now());
    select octet_length(t.v::text) into old_bytes from public.fxw_user_kv t where t.user_id = uid and t.k = kk;
    if old_bytes is null then
      select count(*), coalesce(sum(octet_length(t.v::text)), 0) into cur_n, cur_bytes from public.fxw_user_kv t where t.user_id = uid;
      if cur_n >= 300 then raise exception 'FXW_LIMIT: at most 300 saved items per account' using errcode = 'P0001'; end if;
      if cur_bytes + new_bytes > 5242880 then raise exception 'FXW_LIMIT: account storage is full (5 MB)' using errcode = 'P0001'; end if;
    else
      select coalesce(sum(octet_length(t.v::text)), 0) into cur_bytes from public.fxw_user_kv t where t.user_id = uid and t.k <> kk;
      if cur_bytes + new_bytes > 5242880 then raise exception 'FXW_LIMIT: account storage is full (5 MB)' using errcode = 'P0001'; end if;
    end if;
    -- last writer wins: an older write never replaces a newer one
    insert into public.fxw_user_kv as t (user_id, k, v, updated_at) values (uid, kk, vv, ts)
    on conflict (user_id, k) do update set v = excluded.v, updated_at = excluded.updated_at where t.updated_at <= excluded.updated_at;
    get diagnostics got = row_count;
    if got > 0 then n_ok := n_ok + 1; else n_old := n_old + 1; end if;
  end loop;
  return jsonb_build_object('applied', n_ok, 'ignored_older', n_old);
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_kv_version()
 RETURNS text
 LANGUAGE sql
 IMMUTABLE
 SET search_path TO 'public', 'pg_temp'
AS $function$ select '9.0.0-user-data'::text $function$
;

CREATE OR REPLACE FUNCTION public.fxw_link_partner(p_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare uid uuid := auth.uid(); pr public.fxw_profiles; me public.fxw_profiles;
begin
  if uid is null then raise exception 'FXW_AUTH: sign in first' using errcode = '28000'; end if;
  select * into me from public.fxw_profiles where user_id = uid;
  if me.partner_id is not null then raise exception 'FXW_PARTNER: already linked' using errcode = 'P0001'; end if;
  select * into pr from public.fxw_profiles where partner_code = upper(trim(p_code)) and role = 'partner';
  if not found or pr.user_id = uid then raise exception 'FXW_PARTNER: unknown code' using errcode = 'P0001'; end if;
  update public.fxw_profiles set partner_id = pr.user_id, updated_at = now() where user_id = uid;
  return jsonb_build_object('partner', pr.display_name);
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_log_event(p_account uuid, p_event text, p_data jsonb DEFAULT '{}'::jsonb, p_client_ms bigint DEFAULT NULL::bigint)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare uid uuid := auth.uid();
begin
  if uid is null then raise exception 'FXW_AUTH: sign in first' using errcode = '28000'; end if;
  if p_account is not null and not exists (select 1 from public.fxw_accounts where id = p_account and user_id = uid) then
    raise exception 'FXW_NOT_FOUND: account' using errcode = 'P0001';
  end if;
  if (select count(*) from public.fxw_events where user_id = uid and created_at > now() - interval '1 minute') >= 120 then
    raise exception 'FXW_RATE: too many events' using errcode = 'P0001';
  end if;
  insert into public.fxw_events (user_id, account_id, event, data, client_at)
  values (uid, p_account, p_event, coalesce(p_data, '{}'::jsonb),
          case when p_client_ms is null then null else public.fxw__clamp_ts(p_client_ms) end);
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_me()
 RETURNS jsonb
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare uid uuid := auth.uid(); p public.fxw_profiles; em text; pn text; avatar text;
begin
  if uid is null then raise exception 'FXW_AUTH: sign in first' using errcode = '28000'; end if;
  select * into p from public.fxw_profiles where user_id = uid;
  select email, coalesce(raw_user_meta_data->>'avatar_url', raw_user_meta_data->>'picture') into em, avatar from auth.users where id = uid;
  select display_name into pn from public.fxw_profiles where user_id = p.partner_id;
  return jsonb_build_object('user_id', uid, 'email', em, 'role', coalesce(p.role, 'trader'), 'display_name', p.display_name,
    'partner_code', case when p.role = 'partner' then p.partner_code end, 'partner', pn, 'avatar_url', avatar, 'linked', p.partner_id is not null);
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_modify_trade(p_account uuid, p_client_id text, p_sl numeric, p_tp numeric)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare a public.fxw_accounts; t public.fxw_trades; s int;
begin
  a := public.fxw__own_account(p_account);
  select * into t from public.fxw_trades where account_id = a.id and attempt = a.attempt and client_id = p_client_id and status = 'open' for update;
  if not found then raise exception 'FXW_NOT_FOUND: open trade' using errcode = 'P0001'; end if;
  s := case when t.side = 'BUY' then 1 else -1 end;
  if p_sl is not null and p_sl <= 0 or p_tp is not null and p_tp <= 0 then raise exception 'FXW_INVALID: level' using errcode = 'P0001'; end if;
  if p_sl is not null and (t.open_price - p_sl) * s <= 0 then raise exception 'FXW_INVALID: stop loss on the wrong side' using errcode = 'P0001'; end if;
  if p_tp is not null and (p_tp - t.open_price) * s <= 0 then raise exception 'FXW_INVALID: take profit on the wrong side' using errcode = 'P0001'; end if;
  update public.fxw_trades set sl = p_sl, tp = p_tp, updated_at = now() where id = t.id;
  return public.fxw__state(a);
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_open_trade(p_account uuid, p_client_id text, p_symbol text, p_side text, p_lots numeric, p_price numeric, p_sl numeric DEFAULT NULL::numeric, p_tp numeric DEFAULT NULL::numeric, p_opened_ms bigint DEFAULT NULL::bigint, p_equity numeric DEFAULT NULL::numeric, p_quote jsonb DEFAULT NULL::jsonb)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare a public.fxw_accounts; t public.fxw_trades; n int; s int; c jsonb;
begin
  a := public.fxw__own_account(p_account);
  select * into t from public.fxw_trades where account_id = a.id and attempt = a.attempt and client_id = p_client_id;
  if found then return public.fxw__state(a); end if;                       -- idempotent retry
  if a.challenge and a.status <> 'active' then
    raise exception 'FXW_LOCKED: trading is locked, challenge % (%)', a.status, a.reason using errcode = 'P0001';
  end if;
  if p_side not in ('BUY','SELL') then raise exception 'FXW_INVALID: side' using errcode = 'P0001'; end if;
  s := case when p_side = 'BUY' then 1 else -1 end;
  if p_price is null or p_price <= 0 then raise exception 'FXW_INVALID: price' using errcode = 'P0001'; end if;
  if p_sl is not null and (p_price - p_sl) * s <= 0 then raise exception 'FXW_INVALID: stop loss on the wrong side' using errcode = 'P0001'; end if;
  if p_tp is not null and (p_tp - p_price) * s <= 0 then raise exception 'FXW_INVALID: take profit on the wrong side' using errcode = 'P0001'; end if;
  select count(*) into n from public.fxw_trades where account_id = a.id and status = 'open';
  if n >= 50 then raise exception 'FXW_LIMIT: at most 50 open trades' using errcode = 'P0001'; end if;
  c := public.fxw__check_price('open', p_client_id, p_symbol, p_side, p_price, p_quote, a.challenge, true);
  insert into public.fxw_trades (account_id, user_id, attempt, client_id, symbol, side, lots, open_price, sl, tp, opened_at, open_verified, open_verify_reason)
  values (a.id, a.user_id, a.attempt, p_client_id, upper(p_symbol), p_side, p_lots, p_price, p_sl, p_tp, public.fxw__clamp_ts(p_opened_ms),
          (c->>'verified')::boolean, c->>'reason');
  return public.fxw__apply(a.id, p_equity);
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_partner_overview()
 RETURNS TABLE(user_id uuid, display_name text, status text, phase_name text, challenge boolean, balance numeric, equity numeric, closed_trades bigint, wins bigint, equity_at timestamp with time zone, unverified_trades bigint)
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
begin
  if public.fxw_role() not in ('partner','admin') then raise exception 'FXW_FORBIDDEN: partner only' using errcode = '42501'; end if;
  return query
    select p.user_id, p.display_name, a.status, coalesce(a.rules->'phases'->a.phase->>'name', ''), a.challenge, a.balance, coalesce(a.last_equity, a.balance),
           (select count(*) from public.fxw_trades t where t.account_id = a.id and t.status = 'closed'),
           (select count(*) from public.fxw_trades t where t.account_id = a.id and t.status = 'closed' and t.pnl > 0),
           a.equity_at,
           (select count(*) from public.fxw_trades t where t.account_id = a.id and t.price_verified is false)
    from public.fxw_profiles p left join public.fxw_accounts a on a.user_id = p.user_id
    where p.partner_id = auth.uid() or (public.fxw_role() = 'admin' and p.partner_id is not null);
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_quote_summary()
 RETURNS jsonb
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare uid uuid := auth.uid();
begin
  if uid is null then raise exception 'FXW_AUTH: sign in first' using errcode = '28000'; end if;
  return jsonb_build_object('mode', public.fxw__setting('quote_mode', 'flag'),
    'total',      (select count(*) from public.fxw_trades where user_id = uid and status = 'closed'),
    'verified',   (select count(*) from public.fxw_trades where user_id = uid and status = 'closed' and price_verified is true),
    'unverified', (select count(*) from public.fxw_trades where user_id = uid and status = 'closed' and price_verified is false));
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_report_equity(p_account uuid, p_equity numeric)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare a public.fxw_accounts;
begin
  a := public.fxw__own_account(p_account);
  if p_equity is null or p_equity < 0 or p_equity > a.start_balance * 100 then
    raise exception 'FXW_INVALID: equity out of range' using errcode = 'P0001';
  end if;
  return public.fxw__apply(a.id, p_equity);
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_restart(p_account uuid, p_next boolean DEFAULT false, p_challenge boolean DEFAULT NULL::boolean)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare a public.fxw_accounts; ph int; ch boolean;
begin
  a := public.fxw__own_account(p_account);
  if a.challenge and a.status = 'active' then
    raise exception 'FXW_RESTART_BLOCKED: a running challenge cannot be reset. It must fail or pass first.' using errcode = 'P0001';
  end if;
  ph := a.phase;
  if a.status = 'passed' and coalesce(p_next, false) then ph := least(a.phase + 1, jsonb_array_length(a.rules->'phases') - 1); end if;
  ch := coalesce(p_challenge, a.challenge);
  if not a.challenge and ch then ph := 0; end if;                           -- starting a challenge from free mode begins at phase 1
  update public.fxw_trades set status = 'closed', closed_at = now(), close_price = open_price, pnl = 0, reason = 'RESTART', updated_at = now()
   where account_id = a.id and status = 'open';
  update public.fxw_accounts set attempt = attempt + 1, phase = ph, challenge = ch, status = 'active', reason = '',
         start_balance = (rules->>'size')::numeric, balance = (rules->>'size')::numeric,
         last_equity = null, equity_at = null, day_key = null, day_start_equity = null, started_at = now(), updated_at = now()
   where id = a.id returning * into a;
  return public.fxw__apply(a.id, a.balance);
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_role()
 RETURNS text
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$ select role from public.fxw_profiles where user_id = auth.uid() $function$
;

CREATE OR REPLACE FUNCTION public.fxw_session_end(p_session_id uuid)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'auth', 'pg_temp'
AS $function$
declare uid uuid := auth.uid();
begin
  if uid is null then raise exception 'FXW_AUTH: sign in first' using errcode = '28000'; end if;
  update public.fxw_login_sessions
    set ended_at=coalesce(ended_at,now()), last_seen_at=now()
    where session_id=p_session_id and user_id=uid;
end;
$function$
;

CREATE OR REPLACE FUNCTION public.fxw_session_ping(p_session_id uuid, p_user_agent text DEFAULT ''::text, p_device_label text DEFAULT ''::text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'auth', 'pg_temp'
AS $function$
declare uid uuid := auth.uid();
begin
  if uid is null then raise exception 'FXW_AUTH: sign in first' using errcode = '28000'; end if;
  if p_session_id is null then raise exception 'FXW_INVALID: session id required' using errcode = '22023'; end if;
  insert into public.fxw_login_sessions(session_id,user_id,user_agent,device_label)
  values(p_session_id,uid,left(coalesce(p_user_agent,''),1000),left(coalesce(p_device_label,''),120))
  on conflict(session_id) do update
    set last_seen_at=now(),
        user_agent=excluded.user_agent,
        device_label=excluded.device_label
    where public.fxw_login_sessions.user_id=uid
      and public.fxw_login_sessions.ended_at is null;
  if not found then raise exception 'FXW_SESSION: invalid or ended session' using errcode='42501'; end if;
end;
$function$
;

CREATE OR REPLACE FUNCTION public.fxw_sync()
 RETURNS jsonb
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO 'public', 'pg_temp'
AS $function$
declare uid uuid := auth.uid(); a public.fxw_accounts;
begin
  if uid is null then raise exception 'FXW_AUTH: sign in first' using errcode = '28000'; end if;
  select * into a from public.fxw_accounts where user_id = uid;
  if not found then return jsonb_build_object('state', null, 'open', '[]'::jsonb, 'closed', '[]'::jsonb); end if;
  return jsonb_build_object('state', public.fxw__state(a),
    'open', coalesce((select jsonb_agg(jsonb_build_object('client_id', t.client_id, 'symbol', t.symbol, 'side', t.side, 'lots', t.lots,
              'price', t.open_price, 'sl', t.sl, 'tp', t.tp, 'opened_ms', (extract(epoch from t.opened_at) * 1000)::bigint) order by t.opened_at)
            from public.fxw_trades t where t.account_id = a.id and t.status = 'open'), '[]'::jsonb),
    'closed', coalesce((select jsonb_agg(q.j) from (select jsonb_build_object('client_id', t.client_id, 'symbol', t.symbol, 'side', t.side, 'lots', t.lots,
              'open', t.open_price, 'close', t.close_price, 'pnl', t.pnl, 'reason', t.reason,
              'opened_ms', (extract(epoch from t.opened_at) * 1000)::bigint, 'closed_ms', (extract(epoch from t.closed_at) * 1000)::bigint) as j
            from public.fxw_trades t where t.account_id = a.id and t.status = 'closed' and t.attempt = a.attempt
            order by t.closed_at desc limit 200) q), '[]'::jsonb));
end $function$
;

CREATE OR REPLACE FUNCTION public.fxw_version()
 RETURNS text
 LANGUAGE sql
 IMMUTABLE
 SET search_path TO 'public', 'pg_temp'
AS $function$ select '8.0.2-phase1.5'::text $function$
;

CREATE TRIGGER fxw_audit_account_t AFTER INSERT OR UPDATE ON fxw_accounts FOR EACH ROW EXECUTE FUNCTION fxw__audit_account();

CREATE TRIGGER fxw_audit_no_change BEFORE DELETE OR UPDATE ON fxw_audit_log FOR EACH ROW EXECUTE FUNCTION fxw__audit_immutable();

CREATE TRIGGER fxw_audit_no_truncate BEFORE TRUNCATE ON fxw_audit_log FOR EACH STATEMENT EXECUTE FUNCTION fxw__audit_immutable();

CREATE TRIGGER fxw_audit_profile_t AFTER UPDATE ON fxw_profiles FOR EACH ROW EXECUTE FUNCTION fxw__audit_profile();

CREATE TRIGGER fxw_journal_guard BEFORE INSERT OR UPDATE ON fxw_journal FOR EACH ROW EXECUTE FUNCTION fxw__journal_guard();

CREATE POLICY fxw_accounts_read ON public.fxw_accounts AS PERMISSIVE FOR SELECT TO authenticated USING (((user_id = auth.uid()) OR fxw_is_admin() OR fxw_is_partner_of(user_id)));

CREATE POLICY fxw_audit_read ON public.fxw_audit_log AS PERMISSIVE FOR SELECT TO authenticated USING ((fxw_is_admin() OR (actor = auth.uid())));

CREATE POLICY fxw_equity_read ON public.fxw_equity_log AS PERMISSIVE FOR SELECT TO authenticated USING (((user_id = auth.uid()) OR fxw_is_admin() OR fxw_is_partner_of(user_id)));

CREATE POLICY fxw_events_read ON public.fxw_events AS PERMISSIVE FOR SELECT TO authenticated USING (((user_id = auth.uid()) OR fxw_is_admin() OR fxw_is_partner_of(user_id)));

CREATE POLICY fxw_journal_own ON public.fxw_journal AS PERMISSIVE FOR ALL TO authenticated USING ((user_id = auth.uid())) WITH CHECK ((user_id = auth.uid()));

CREATE POLICY fxw_kv_delete ON public.fxw_user_kv AS PERMISSIVE FOR DELETE TO authenticated USING ((user_id = auth.uid()));

CREATE POLICY fxw_kv_insert ON public.fxw_user_kv AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK ((user_id = auth.uid()));

CREATE POLICY fxw_kv_select ON public.fxw_user_kv AS PERMISSIVE FOR SELECT TO authenticated USING ((user_id = auth.uid()));

CREATE POLICY fxw_kv_update ON public.fxw_user_kv AS PERMISSIVE FOR UPDATE TO authenticated USING ((user_id = auth.uid())) WITH CHECK ((user_id = auth.uid()));

CREATE POLICY fxw_plans_read ON public.fxw_plans AS PERMISSIVE FOR SELECT TO authenticated USING ((active OR fxw_is_admin()));

CREATE POLICY fxw_profiles_read ON public.fxw_profiles AS PERMISSIVE FOR SELECT TO authenticated USING (((user_id = auth.uid()) OR fxw_is_admin() OR fxw_is_partner_of(user_id)));

CREATE POLICY fxw_profiles_upd ON public.fxw_profiles AS PERMISSIVE FOR UPDATE TO authenticated USING ((user_id = auth.uid())) WITH CHECK ((user_id = auth.uid()));

CREATE POLICY fxw_trades_read ON public.fxw_trades AS PERMISSIVE FOR SELECT TO authenticated USING (((user_id = auth.uid()) OR fxw_is_admin() OR fxw_is_partner_of(user_id)));

CREATE POLICY own_delete ON public.bt_dataset_chunks AS PERMISSIVE FOR DELETE TO authenticated USING (((user_id = ( SELECT auth.uid() AS uid)) AND (EXISTS ( SELECT 1
   FROM bt_datasets d
  WHERE ((d.id = bt_dataset_chunks.dataset_id) AND (d.user_id = ( SELECT auth.uid() AS uid)))))));

CREATE POLICY own_delete ON public.bt_datasets AS PERMISSIVE FOR DELETE TO authenticated USING ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_delete ON public.bt_drawings AS PERMISSIVE FOR DELETE TO authenticated USING (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_drawings.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_delete ON public.bt_imports AS PERMISSIVE FOR DELETE TO authenticated USING ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_delete ON public.bt_indicator_templates AS PERMISSIVE FOR DELETE TO authenticated USING ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_delete ON public.bt_journal AS PERMISSIVE FOR DELETE TO authenticated USING (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_journal.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_delete ON public.bt_layouts AS PERMISSIVE FOR DELETE TO authenticated USING (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_layouts.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_delete ON public.bt_prop_configs AS PERMISSIVE FOR DELETE TO authenticated USING ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_delete ON public.bt_screenshots AS PERMISSIVE FOR DELETE TO authenticated USING (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_screenshots.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_delete ON public.bt_sessions AS PERMISSIVE FOR DELETE TO authenticated USING ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_delete ON public.bt_settings AS PERMISSIVE FOR DELETE TO authenticated USING ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_delete ON public.bt_strategies AS PERMISSIVE FOR DELETE TO authenticated USING ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_delete ON public.bt_trades AS PERMISSIVE FOR DELETE TO authenticated USING (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_trades.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_delete ON public.bt_zones AS PERMISSIVE FOR DELETE TO authenticated USING (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_zones.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_insert ON public.bt_dataset_chunks AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK (((user_id = ( SELECT auth.uid() AS uid)) AND (EXISTS ( SELECT 1
   FROM bt_datasets d
  WHERE ((d.id = bt_dataset_chunks.dataset_id) AND (d.user_id = ( SELECT auth.uid() AS uid)))))));

CREATE POLICY own_insert ON public.bt_datasets AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_insert ON public.bt_drawings AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_drawings.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_insert ON public.bt_imports AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_insert ON public.bt_indicator_templates AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_insert ON public.bt_journal AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_journal.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_insert ON public.bt_layouts AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_layouts.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_insert ON public.bt_prop_configs AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_insert ON public.bt_screenshots AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_screenshots.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_insert ON public.bt_sessions AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_insert ON public.bt_settings AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_insert ON public.bt_strategies AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_insert ON public.bt_trades AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_trades.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_insert ON public.bt_zones AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_zones.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_select ON public.bt_dataset_chunks AS PERMISSIVE FOR SELECT TO authenticated USING (((user_id = ( SELECT auth.uid() AS uid)) AND (EXISTS ( SELECT 1
   FROM bt_datasets d
  WHERE ((d.id = bt_dataset_chunks.dataset_id) AND (d.user_id = ( SELECT auth.uid() AS uid)))))));

CREATE POLICY own_select ON public.bt_datasets AS PERMISSIVE FOR SELECT TO authenticated USING ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_select ON public.bt_drawings AS PERMISSIVE FOR SELECT TO authenticated USING (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_drawings.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_select ON public.bt_imports AS PERMISSIVE FOR SELECT TO authenticated USING ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_select ON public.bt_indicator_templates AS PERMISSIVE FOR SELECT TO authenticated USING ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_select ON public.bt_journal AS PERMISSIVE FOR SELECT TO authenticated USING (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_journal.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_select ON public.bt_layouts AS PERMISSIVE FOR SELECT TO authenticated USING (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_layouts.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_select ON public.bt_prop_configs AS PERMISSIVE FOR SELECT TO authenticated USING ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_select ON public.bt_screenshots AS PERMISSIVE FOR SELECT TO authenticated USING (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_screenshots.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_select ON public.bt_sessions AS PERMISSIVE FOR SELECT TO authenticated USING ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_select ON public.bt_settings AS PERMISSIVE FOR SELECT TO authenticated USING ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_select ON public.bt_strategies AS PERMISSIVE FOR SELECT TO authenticated USING ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_select ON public.bt_trades AS PERMISSIVE FOR SELECT TO authenticated USING (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_trades.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_select ON public.bt_zones AS PERMISSIVE FOR SELECT TO authenticated USING (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_zones.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_update ON public.bt_dataset_chunks AS PERMISSIVE FOR UPDATE TO authenticated USING (((user_id = ( SELECT auth.uid() AS uid)) AND (EXISTS ( SELECT 1
   FROM bt_datasets d
  WHERE ((d.id = bt_dataset_chunks.dataset_id) AND (d.user_id = ( SELECT auth.uid() AS uid))))))) WITH CHECK (((user_id = ( SELECT auth.uid() AS uid)) AND (EXISTS ( SELECT 1
   FROM bt_datasets d
  WHERE ((d.id = bt_dataset_chunks.dataset_id) AND (d.user_id = ( SELECT auth.uid() AS uid)))))));

CREATE POLICY own_update ON public.bt_datasets AS PERMISSIVE FOR UPDATE TO authenticated USING ((user_id = ( SELECT auth.uid() AS uid))) WITH CHECK ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_update ON public.bt_drawings AS PERMISSIVE FOR UPDATE TO authenticated USING (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_drawings.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid)))))))) WITH CHECK (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_drawings.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_update ON public.bt_imports AS PERMISSIVE FOR UPDATE TO authenticated USING ((user_id = ( SELECT auth.uid() AS uid))) WITH CHECK ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_update ON public.bt_indicator_templates AS PERMISSIVE FOR UPDATE TO authenticated USING ((user_id = ( SELECT auth.uid() AS uid))) WITH CHECK ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_update ON public.bt_journal AS PERMISSIVE FOR UPDATE TO authenticated USING (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_journal.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid)))))))) WITH CHECK (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_journal.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_update ON public.bt_layouts AS PERMISSIVE FOR UPDATE TO authenticated USING (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_layouts.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid)))))))) WITH CHECK (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_layouts.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_update ON public.bt_prop_configs AS PERMISSIVE FOR UPDATE TO authenticated USING ((user_id = ( SELECT auth.uid() AS uid))) WITH CHECK ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_update ON public.bt_screenshots AS PERMISSIVE FOR UPDATE TO authenticated USING (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_screenshots.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid)))))))) WITH CHECK (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_screenshots.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_update ON public.bt_sessions AS PERMISSIVE FOR UPDATE TO authenticated USING ((user_id = ( SELECT auth.uid() AS uid))) WITH CHECK ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_update ON public.bt_settings AS PERMISSIVE FOR UPDATE TO authenticated USING ((user_id = ( SELECT auth.uid() AS uid))) WITH CHECK ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_update ON public.bt_strategies AS PERMISSIVE FOR UPDATE TO authenticated USING ((user_id = ( SELECT auth.uid() AS uid))) WITH CHECK ((user_id = ( SELECT auth.uid() AS uid)));

CREATE POLICY own_update ON public.bt_trades AS PERMISSIVE FOR UPDATE TO authenticated USING (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_trades.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid)))))))) WITH CHECK (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_trades.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE POLICY own_update ON public.bt_zones AS PERMISSIVE FOR UPDATE TO authenticated USING (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_zones.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid)))))))) WITH CHECK (((user_id = ( SELECT auth.uid() AS uid)) AND ((session_id IS NULL) OR (EXISTS ( SELECT 1
   FROM bt_sessions s
  WHERE ((s.id = bt_zones.session_id) AND (s.user_id = ( SELECT auth.uid() AS uid))))))));

CREATE INDEX bt_drawings_session_idx ON public.bt_drawings USING btree (session_id);

CREATE INDEX bt_journal_session_idx ON public.bt_journal USING btree (session_id);

CREATE INDEX bt_layouts_session_idx ON public.bt_layouts USING btree (session_id);

CREATE INDEX bt_screenshots_session_idx ON public.bt_screenshots USING btree (session_id);

CREATE INDEX bt_trades_session_idx ON public.bt_trades USING btree (session_id);

CREATE INDEX bt_zones_session_idx ON public.bt_zones USING btree (session_id);

CREATE INDEX fxw_audit_at_idx ON public.fxw_audit_log USING btree (at DESC);

CREATE INDEX fxw_equity_log_idx ON public.fxw_equity_log USING btree (account_id, created_at DESC);

CREATE INDEX fxw_events_user_idx ON public.fxw_events USING btree (user_id, created_at DESC);

CREATE INDEX fxw_login_sessions_active_idx ON public.fxw_login_sessions USING btree (last_seen_at DESC) WHERE (ended_at IS NULL);

CREATE INDEX fxw_login_sessions_user_last_seen_idx ON public.fxw_login_sessions USING btree (user_id, last_seen_at DESC);

CREATE INDEX fxw_trades_acc_idx ON public.fxw_trades USING btree (account_id, status);

CREATE INDEX fxw_trades_unverified_idx ON public.fxw_trades USING btree (user_id) WHERE (price_verified IS FALSE);

CREATE INDEX fxw_trades_user_idx ON public.fxw_trades USING btree (user_id, opened_at DESC);

CREATE INDEX fxw_user_kv_user_updated ON public.fxw_user_kv USING btree (user_id, updated_at);

CREATE UNIQUE INDEX fxw_accounts_one_per_user ON public.fxw_accounts USING btree (user_id);

-- Table privileges copied from the source project.
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_dataset_chunks TO authenticated;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_datasets TO authenticated;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_drawings TO authenticated;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_imports TO authenticated;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_indicator_templates TO authenticated;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_journal TO authenticated;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_layouts TO authenticated;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_prop_configs TO authenticated;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_screenshots TO authenticated;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_sessions TO authenticated;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_settings TO authenticated;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_strategies TO authenticated;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_trades TO authenticated;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_zones TO authenticated;
GRANT SELECT ON TABLE public.fxw_accounts TO authenticated;
GRANT SELECT ON TABLE public.fxw_audit_log TO authenticated;
GRANT SELECT ON TABLE public.fxw_equity_log TO authenticated;
GRANT SELECT ON TABLE public.fxw_events TO authenticated;
GRANT DELETE, INSERT, SELECT, UPDATE ON TABLE public.fxw_journal TO authenticated;
GRANT SELECT ON TABLE public.fxw_plans TO authenticated;
GRANT SELECT ON TABLE public.fxw_profiles TO authenticated;
GRANT SELECT ON TABLE public.fxw_trades TO authenticated;
GRANT DELETE, SELECT ON TABLE public.fxw_user_kv TO authenticated;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_dataset_chunks TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_datasets TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_drawings TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_imports TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_indicator_templates TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_journal TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_layouts TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_prop_configs TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_screenshots TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_sessions TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_settings TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_strategies TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_trades TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.bt_zones TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.fxw_accounts TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.fxw_audit_log TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.fxw_equity_log TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.fxw_events TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.fxw_journal TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.fxw_login_sessions TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.fxw_plans TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.fxw_profiles TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.fxw_secrets TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.fxw_settings TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.fxw_trades TO service_role;
GRANT DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE public.fxw_user_kv TO service_role;

-- Auth user lifecycle triggers.
CREATE TRIGGER fxw_on_auth_user_created
AFTER INSERT ON auth.users
FOR EACH ROW EXECUTE FUNCTION public.fxw__new_user();

CREATE TRIGGER fxw_owner_admin_after_auth
AFTER INSERT OR UPDATE OF email_confirmed_at ON auth.users
FOR EACH ROW EXECUTE FUNCTION public.fxw__owner_admin_bootstrap();

-- FX WOLVER default plan and quote settings.
INSERT INTO public.fxw_plans (id,name,size,daily_loss_pct,max_loss_pct,reset_hour_utc,phases,active,created_at)
VALUES ('demo-10k','Demo challenge 10k',10000,5,10,0,
'[{"name":"Phase 1","split":0,"target":8,"min_days":5},{"name":"Phase 2","split":0,"target":5,"min_days":5},{"name":"Funded","split":80,"target":0,"min_days":0}]'::jsonb,true,'2026-12-08T14:22:41.074228+00:00')
ON CONFLICT (id) DO NOTHING;

INSERT INTO public.fxw_settings(key,value,updated_at) VALUES
('quote_mode','flag','2026-12-08T14:22:41.074228+00:00'),
('quote_tolerance_pct','0.15','2026-12-08T14:22:41.074228+00:00'),
('quote_max_age_s','120','2026-12-08T14:22:41.074228+00:00')
ON CONFLICT (key) DO NOTHING;
