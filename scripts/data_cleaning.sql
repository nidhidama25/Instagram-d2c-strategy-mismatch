-- ============================================
-- DATA CLEANING & VALIDATION
-- Run this after loading brand_profiles and all_post_data into SQLite
-- ============================================

-- 1. Duplicate check
SELECT brand_name, post_date, content_format, COUNT(*) as dupes
FROM all_post_data
GROUP BY brand_name, post_date, content_format
HAVING COUNT(*) > 1;

-- 2. Missing values
SELECT
  SUM(CASE WHEN brand_name IS NULL OR brand_name = '' THEN 1 ELSE 0 END) as missing_brand,
  SUM(CASE WHEN likes IS NULL THEN 1 ELSE 0 END) as missing_likes,
  SUM(CASE WHEN content_format IS NULL OR content_format = '' THEN 1 ELSE 0 END) as missing_format,
  SUM(CASE WHEN content_theme IS NULL OR content_theme = '' THEN 1 ELSE 0 END) as missing_theme
FROM all_post_data;

-- 3. Outlier check
SELECT brand_name, post_date, likes, comments, saves
FROM all_post_data
WHERE likes > 100000 OR comments > 10000 OR saves > 20000
ORDER BY likes DESC;

-- 4. Join validation — do all posts link to a known brand?
SELECT p.brand_name, COUNT(*) as orphan_posts
FROM all_post_data p
LEFT JOIN brand_profiles b ON p.brand_name = b.brand_name
WHERE b.brand_name IS NULL
GROUP BY p.brand_name;

-- 5. Archetype distribution — balanced enough for analysis?
SELECT b.archetype,
  COUNT(DISTINCT p.brand_name) as brands,
  COUNT(*) as total_posts
FROM all_post_data p
JOIN brand_profiles b ON p.brand_name = b.brand_name
GROUP BY b.archetype
ORDER BY total_posts DESC;

-- 6. Date range
SELECT MIN(post_date) as earliest, MAX(post_date) as latest,
  COUNT(DISTINCT post_date) as unique_dates
FROM all_post_data;

-- 7. Posts per brand (should be ~25-30 each)
SELECT p.brand_name, b.archetype, COUNT(*) as posts
FROM all_post_data p
JOIN brand_profiles b ON p.brand_name = b.brand_name
GROUP BY p.brand_name, b.archetype
ORDER BY posts DESC;
