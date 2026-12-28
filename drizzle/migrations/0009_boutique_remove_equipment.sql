CREATE OR REPLACE FUNCTION public.retirer_equipement(categorie_choisie text)
RETURNS void LANGUAGE sql SECURITY INVOKER SET search_path = public AS $$
  SELECT public.equiper_article(categorie_choisie, NULL::text);
$$;
REVOKE ALL ON FUNCTION public.retirer_equipement(text) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.retirer_equipement(text) TO authenticated;