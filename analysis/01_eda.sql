-- ============================================
-- 01: EXPLORATORY DATA ANALYSIS
-- First look at the dataset shape and distributions
-- ============================================

-- Dataset overview
SELECT
  COUNT(*) as total_posts,
  COUNT(DISTINCT brand_name) as total_brands,
  MIN(post_date) as date_from,
  MAX(post_date) as date_to
FROM all_post_data;

-- Posts per brand
SELECT p.brand_name, b.archetype, b.category,
  COUNT(*) as posts
FROM all_post_data p
JOIN brand_profiles b ON p.brand_name = b.brand_name
GROUP BY p.brand_name, b.archetype, b.category
ORDER BY posts DESC;

-- Content format distribution
SELECT content_format, COUNT(*) as posts,
  ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM all_post_data), 1) as pct
FROM all_post_data
GROUP BY content_format
ORDER BY posts DESC;

-- First look at engagement by brand
SELECT p.brand_name, b.archetype, b.buyer_mode,
  ROUND(AVG(p.likes)) as avg_likes,
  ROUND(AVG(p.comments)) as avg_comments,
  ROUND(AVG(p.saves)) as avg_saves,
  ROUND(AVG(p.shares)) as avg_shares,
  ROUND(AVG(p.engagement_rate), 2) as avg_eng_rate
FROM all_post_data p
JOIN brand_profiles b ON p.brand_name = b.brand_name
GROUP BY p.brand_name, b.archetype, b.buyer_mode
ORDER BY avg_likes DESC;

-- Follower count vs engagement rate (size doesn't equal performance)
SELECT p.brand_name, b.followers, b.archetype,
  ROUND(AVG(p.engagement_rate), 2) as avg_eng_rate,
  ROUND(AVG(p.saves * 100.0 / NULLIF(p.likes, 0)), 1) as avg_SLR
FROM all_post_data p
JOIN brand_profiles b ON p.brand_name = b.brand_name
GROUP BY p.brand_name, b.followers, b.archetype
ORDER BY b.followers DESC;
