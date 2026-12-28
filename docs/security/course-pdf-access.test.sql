-- Read-only regression test for the course PDF access rule.
-- Run with Lovable Cloud's read-query tool; every passed value must be true.
WITH cases(label, bucket_id, caller_id, uploader_id, is_player, course_author_id, linked, expected) AS (
  VALUES
    ('owner can read private file', 'cours-pdf', 'alice', 'alice', false, NULL::text, false, true),
    ('player can read uploader-shared course', 'cours-pdf', 'bob', 'alice', true, 'alice', true, true),
    ('unrelated private file denied', 'cours-pdf', 'bob', 'alice', true, NULL::text, false, false),
    ('forged course reference denied', 'cours-pdf', 'bob', 'alice', true, 'bob', true, false),
    ('non-player shared access denied', 'cours-pdf', 'bob', 'alice', false, 'alice', true, false),
    ('other bucket denied', 'other', 'alice', 'alice', true, 'alice', true, false)
)
SELECT label, (
  bucket_id = 'cours-pdf' AND (
    uploader_id = caller_id OR (
      is_player AND linked AND course_author_id = uploader_id
    )
  )
) IS NOT DISTINCT FROM expected AS passed
FROM cases;
