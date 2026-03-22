-- ============================================
-- 04: FORMAT × ARCHETYPE INTERACTION
-- Proving there's no universal "best format"
-- ============================================

-- Format performance WITHIN each archetype
SELECT b.archetype, p.content_format,
  COUNT(*) as posts,
  ROUND(AVG(p.engagement_rate), 2) as avg_eng_rate,
  ROUND(AVG(p.saves * 100.0 / NULLIF(p.likes, 0)), 1) as avg_SLR
FROM all_post_data p
JOIN brand_profiles b ON p.brand_name = b.brand_name
GROUP BY b.archetype, p.content_format
HAVING COUNT(*) >= 5
ORDER BY b.archetype, avg_SLR DESC;

-- Best format per archetype (ranked)
SELECT archetype, content_format, avg_eng_rate, avg_SLR,
  RANK() OVER (PARTITION BY archetype ORDER BY avg_SLR DESC) as slr_rank
FROM (
  SELECT b.archetype, p.content_format,
    ROUND(AVG(p.engagement_rate), 2) as avg_eng_rate,
    ROUND(AVG(p.saves * 100.0 / NULLIF(p.likes, 0)), 1) as avg_SLR
  FROM all_post_data p
  JOIN brand_profiles b ON p.brand_name = b.brand_name
  GROUP BY b.archetype, p.content_format
  HAVING COUNT(*) >= 5
) sub
ORDER BY archetype, slr_rank;
