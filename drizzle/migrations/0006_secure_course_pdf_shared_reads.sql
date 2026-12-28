ALTER POLICY "cours pdf lecture" ON storage.objects TO authenticated USING (
  bucket_id = 'cours-pdf'
  AND (
    (storage.foldername(name))[1] = (select auth.uid()::text)
    OR (
      (select public.est_joueur((select auth.uid())))
      AND EXISTS (
        SELECT 1 FROM public.courses c
        WHERE c.pdf_path = storage.objects.name
          AND c.author_id::text = (storage.foldername(storage.objects.name))[1]
      )
    )
  )
);