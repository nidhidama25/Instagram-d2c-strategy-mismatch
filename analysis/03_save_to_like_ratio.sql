-- ============================================
-- 03: SAVE-TO-LIKE RATIO DEEP DIVE
-- The signature metric — proving saves matter more than likes
-- ============================================

-- SLR by archetype (the headline number)
SELECT b.archetype,
  ROUND(AVG(p.saves * 100.0 / NULLIF(p.likes, 0)), 1) as avg_SLR,
  ROUND(MIN(p.saves * 100.0 / NULLIF(p.likes, 0)), 1) as min_SLR,
  ROUND(MAX(p.saves * 100.0 / NULLIF(p.likes, 0)), 1) as max_SLR
FROM all_post_data p
JOIN brand_profiles b ON p.brand_name = b.brand_name
GROUP BY b.archetype
ORDER BY avg_SLR DESC;

-- SLR by brand (who's actually driving the archetype averages?)
SELECT b.archetype, p.brand_name, b.category,
  ROUND(AVG(p.saves * 100.0 / NULLIF(p.likes, 0)), 1) as avg_SLR,
  ROUND(AVG(p.likes)) as avg_likes,
  ROUND(AVG(p.saves)) as avg_saves
FROM all_post_data p
JOIN brand_profiles b ON p.brand_name = b.brand_name
GROUP BY b.archetype, p.brand_name, b.category
ORDER BY avg_SLR DESC;

-- SLR by buyer_mode × archetype (the playbook proof)
SELECT b.buyer_mode, b.archetype,
  COUNT(DISTINCT p.brand_name) as brands,
  ROUND(AVG(p.saves * 100.0 / NULLIF(p.likes, 0)), 1) as avg_SLR
FROM all_post_data p
JOIN brand_profiles b ON p.brand_name = b.brand_name
GROUP BY b.buyer_mode, b.archetype
ORDER BY b.buyer_mode, avg_SLR DESC;
