-- ============================================
-- 02: ARCHETYPE PERFORMANCE ANALYSIS
-- Core question: Which archetype "wins" — and what KIND of engagement?
-- ============================================

-- Headline: engagement by archetype
SELECT b.archetype,
  COUNT(*) as total_posts,
  COUNT(DISTINCT p.brand_name) as brands,
  ROUND(AVG(p.likes)) as avg_likes,
  ROUND(AVG(p.comments)) as avg_comments,
  ROUND(AVG(p.saves)) as avg_saves,
  ROUND(AVG(p.shares)) as avg_shares,
  ROUND(AVG(p.engagement_rate), 2) as avg_eng_rate
FROM all_post_data p
JOIN brand_profiles b ON p.brand_name = b.brand_name
GROUP BY b.archetype
ORDER BY avg_eng_rate DESC;

-- Engagement COMPOSITION by archetype (the "engagement is a lie" proof)
SELECT b.archetype,
  ROUND(AVG(p.likes) * 100.0 /
    (AVG(p.likes) + AVG(p.comments) + AVG(p.saves) + AVG(p.shares)), 1)
    as likes_pct,
  ROUND(AVG(p.saves) * 100.0 /
    (AVG(p.likes) + AVG(p.comments) + AVG(p.saves) + AVG(p.shares)), 1)
    as saves_pct,
  ROUND(AVG(p.comments) * 100.0 /
    (AVG(p.likes) + AVG(p.comments) + AVG(p.saves) + AVG(p.shares)), 1)
    as comments_pct,
  ROUND(AVG(p.shares) * 100.0 /
    (AVG(p.likes) + AVG(p.comments) + AVG(p.saves) + AVG(p.shares)), 1)
    as shares_pct
FROM all_post_data p
JOIN brand_profiles b ON p.brand_name = b.brand_name
GROUP BY b.archetype
ORDER BY saves_pct DESC;

-- Per-brand within each archetype (who's best/worst in their group?)
SELECT b.archetype, p.brand_name,
  ROUND(AVG(p.engagement_rate), 2) as avg_eng_rate,
  ROUND(AVG(p.saves * 100.0 / NULLIF(p.likes, 0)), 1) as avg_SLR,
  COUNT(*) as posts
FROM all_post_data p
JOIN brand_profiles b ON p.brand_name = b.brand_name
GROUP BY b.archetype, p.brand_name
ORDER BY b.archetype, avg_eng_rate DESC;
