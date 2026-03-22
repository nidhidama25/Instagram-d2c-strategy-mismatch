-- ============================================
-- 07: BUYER MODE × ARCHETYPE ANALYSIS
-- Does purchase psychology predict the optimal archetype?
-- ============================================

-- The playbook query: buyer_mode × archetype → SLR
SELECT b.buyer_mode, b.archetype,
  COUNT(DISTINCT p.brand_name) as brands,
  COUNT(*) as posts,
  ROUND(AVG(p.engagement_rate), 2) as avg_eng_rate,
  ROUND(AVG(p.saves * 100.0 / NULLIF(p.likes, 0)), 1) as avg_SLR,
  ROUND(AVG(p.saves)) as avg_saves,
  ROUND(AVG(p.likes)) as avg_likes
FROM all_post_data p
JOIN brand_profiles b ON p.brand_name = b.brand_name
GROUP BY b.buyer_mode, b.archetype
ORDER BY b.buyer_mode, avg_SLR DESC;

-- Which archetype wins for Research-mode buyers?
SELECT b.archetype,
  ROUND(AVG(p.saves * 100.0 / NULLIF(p.likes, 0)), 1) as avg_SLR,
  ROUND(AVG(p.engagement_rate), 2) as avg_eng_rate,
  COUNT(DISTINCT p.brand_name) as brands
FROM all_post_data p
JOIN brand_profiles b ON p.brand_name = b.brand_name
WHERE b.buyer_mode = 'Research'
GROUP BY b.archetype
ORDER BY avg_SLR DESC;

-- Which archetype wins for Impulse-mode buyers?
SELECT b.archetype,
  ROUND(AVG(p.engagement_rate), 2) as avg_eng_rate,
  ROUND(AVG(p.shares)) as avg_shares,
  ROUND(AVG(p.likes)) as avg_likes,
  COUNT(DISTINCT p.brand_name) as brands
FROM all_post_data p
JOIN brand_profiles b ON p.brand_name = b.brand_name
WHERE b.buyer_mode = 'Impulse'
GROUP BY b.archetype
ORDER BY avg_eng_rate DESC;
