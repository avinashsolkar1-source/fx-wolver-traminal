-- Seed the default FX WOLVER demo plan and quote settings.
INSERT INTO public.fxw_plans (id,name,size,daily_loss_pct,max_loss_pct,reset_hour_utc,phases,active,created_at)
VALUES ('demo-10k','Demo challenge 10k',10000,5,10,0,
'[{"name":"Phase 1","split":0,"target":8,"min_days":5},{"name":"Phase 2","split":0,"target":5,"min_days":5},{"name":"Funded","split":80,"target":0,"min_days":0}]'::jsonb,true,'2026-12-08T14:22:41.074228+00:00')
ON CONFLICT (id) DO NOTHING;

INSERT INTO public.fxw_settings(key,value,updated_at) VALUES
('quote_mode','flag','2026-12-08T14:22:41.074228+00:00'),
('quote_tolerance_pct','0.15','2026-12-08T14:22:41.074228+00:00'),
('quote_max_age_s','120','2026-12-08T14:22:41.074228+00:00')
ON CONFLICT (key) DO NOTHING;
