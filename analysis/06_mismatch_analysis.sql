-- ============================================
-- 06: MISMATCH ANALYSIS
-- Within the same category, does archetype choice matter?
-- ============================================

-- Category-level comparison
SELECT b.category, b.archetype, b.buyer_mode,
  COUNT(DISTINCT p.brand_name) as brands,
  ROUND(AVG(p.engagement_rate), 2) as avg_eng_rate,
  ROUND(AVG(p.saves * 100.0 / NULLIF(p.likes, 0)), 1) as avg_SLR
FROM all_post_data p
JOIN brand_profiles b ON p.brand_name = b.brand_name
GROUP BY b.category, b.archetype, b.buyer_mode
ORDER BY b.category, avg_SLR DESC;

-- Beauty & Skincare deep dive (strongest mismatch test)
SELECT p.brand_name, b.archetype,
  ROUND(AVG(p.engagement_rate), 2) as avg_eng_rate,
  ROUND(AVG(p.saves * 100.0 / NULLIF(p.likes, 0)), 1) as avg_SLR,
  ROUND(AVG(p.likes)) as avg_likes,
  ROUND(AVG(p.saves)) as avg_saves
FROM all_post_data p
JOIN brand_profiles b ON p.brand_name = b.brand_name
WHERE b.category = 'Beauty & Skincare'
GROUP BY p.brand_name, b.archetype
ORDER BY avg_SLR DESC;

-- Health & Wellness: Educator vs Influencer Machine
SELECT p.brand_name, b.archetype,
  ROUND(AVG(p.engagement_rate), 2) as avg_eng_rate,
  ROUND(AVG(p.saves * 100.0 / NULLIF(p.likes, 0)), 1) as avg_SLR
FROM all_post_data p
JOIN brand_profiles b ON p.brand_name = b.brand_name
WHERE b.category = 'Health & Wellness'
GROUP BY p.brand_name, b.archetype
ORDER BY avg_SLR DESC;
