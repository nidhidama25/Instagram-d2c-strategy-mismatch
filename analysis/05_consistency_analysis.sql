-- ============================================
-- 05: CONSISTENCY ANALYSIS
-- Does sticking to your archetype improve performance?
-- ============================================

-- Archetype purity score per brand
-- (what % of posts match the brand's assigned archetype themes?)
SELECT p.brand_name, b.archetype,
  COUNT(*) as total_posts,
  SUM(CASE
    WHEN b.archetype = 'Educator' AND p.content_theme IN
      ('Ingredient Breakdown','Myth Busting','How-To Tutorial','Industry Fact',
       'Health Tip','FAQ','Comparison Post','Behind The Scenes')
      THEN 1
    WHEN b.archetype = 'Entertainer' AND p.content_theme IN
      ('Trending Meme','Pop Culture Reference','Relatable Humor','Funny Skit',
       'Celebrity Collab','Trend-jacking','Product Launch','Contest/Giveaway')
      THEN 1
    WHEN b.archetype = 'Influencer Machine' AND p.content_theme IN
      ('Influencer Testimonial','Creator UGC','Unboxing Video','Review Clip',
       'Before-After','Expert Quote')
      THEN 1
    WHEN b.archetype = 'Community Builder' AND p.content_theme IN
      ('Customer Story','Poll/Question','User Spotlight','Contest',
       'Repost UGC','Behind The Scenes Team')
      THEN 1
    WHEN b.archetype = 'Aesthetic Curator' AND p.content_theme IN
      ('Product Aesthetic','Lifestyle Flat Lay','Minimalist Showcase',
       'Color Palette Post','Packaging Reveal')
      THEN 1
    ELSE 0
  END) as on_archetype_posts,
  ROUND(SUM(CASE
    WHEN b.archetype = 'Educator' AND p.content_theme IN
      ('Ingredient Breakdown','Myth Busting','How-To Tutorial','Industry Fact',
       'Health Tip','FAQ','Comparison Post','Behind The Scenes')
      THEN 1
    WHEN b.archetype = 'Entertainer' AND p.content_theme IN
      ('Trending Meme','Pop Culture Reference','Relatable Humor','Funny Skit',
       'Celebrity Collab','Trend-jacking','Product Launch','Contest/Giveaway')
      THEN 1
    WHEN b.archetype = 'Influencer Machine' AND p.content_theme IN
      ('Influencer Testimonial','Creator UGC','Unboxing Video','Review Clip',
       'Before-After','Expert Quote')
      THEN 1
    WHEN b.archetype = 'Community Builder' AND p.content_theme IN
      ('Customer Story','Poll/Question','User Spotlight','Contest',
       'Repost UGC','Behind The Scenes Team')
      THEN 1
    WHEN b.archetype = 'Aesthetic Curator' AND p.content_theme IN
      ('Product Aesthetic','Lifestyle Flat Lay','Minimalist Showcase',
       'Color Palette Post','Packaging Reveal')
      THEN 1
    ELSE 0
  END) * 100.0 / COUNT(*), 1) as purity_pct,
  ROUND(AVG(p.engagement_rate), 2) as avg_eng_rate,
  ROUND(AVG(p.saves * 100.0 / NULLIF(p.likes, 0)), 1) as avg_SLR
FROM all_post_data p
JOIN brand_profiles b ON p.brand_name = b.brand_name
GROUP BY p.brand_name, b.archetype
ORDER BY purity_pct DESC;
