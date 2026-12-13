UPDATE reports r
  JOIN barangay_settings s ON s.id = 1
   SET r.chairman_name = s.chairman
 WHERE s.chairman <> ''
   AND (r.chairman_name IS NULL OR r.chairman_name <> s.chairman);
