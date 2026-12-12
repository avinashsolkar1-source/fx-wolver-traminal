CREATE TRIGGER fxw_on_auth_user_created AFTER INSERT ON auth.users FOR EACH ROW EXECUTE FUNCTION public.fxw__new_user();

CREATE TRIGGER fxw_owner_admin_after_auth AFTER INSERT OR UPDATE OF email_confirmed_at ON auth.users FOR EACH ROW EXECUTE FUNCTION public.fxw__owner_admin_bootstrap();