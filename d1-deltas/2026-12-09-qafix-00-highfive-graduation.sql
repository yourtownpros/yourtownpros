-- Dec 9 2026: QA finding M2. High Five Massage (McKinney, TX) was created
-- Dec 7 (delta 2026-12-07-cheerland-05-highfive.sql) AFTER the item-109
-- graduation proposal list was built, so it missed the Dec 8 flip
-- (2026-12-08-item109-graduations.sql). Its stored verified_fact_count is 6
-- (set at insert: rating 4.8 with 78 reviews, hours, website, phone), so it
-- clears the same bar. Same guarded form as the Dec 8 delta: the flip is a
-- no-op unless the row is STILL noindex with verified_fact_count>=3 at
-- apply time. Phone guard: (469) 927-6466 is High Five's own number per the
-- locked Dec 7 corrections; no other row is touched.
UPDATE listings SET publish_state='index', indexable=1 WHERE path IN ('med-spas/high-five-massage-mckinney') AND publish_state='noindex' AND verified_fact_count>=3;
