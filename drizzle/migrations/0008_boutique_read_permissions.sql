GRANT SELECT ON public.boutique_catalogue, public.boutique_achats, public.boutique_equipements TO authenticated;
GRANT ALL ON public.boutique_catalogue, public.boutique_achats, public.boutique_equipements TO service_role;
GRANT SELECT (isicoins) ON public.profiles TO authenticated;
REVOKE UPDATE (isicoins) ON public.profiles FROM authenticated, anon;
CREATE INDEX IF NOT EXISTS boutique_achats_article_idx ON public.boutique_achats (article);
CREATE INDEX IF NOT EXISTS boutique_equipements_article_idx ON public.boutique_equipements (article);
ALTER POLICY "achats lecture propre" ON public.boutique_achats USING ((select auth.uid()) = user_id);