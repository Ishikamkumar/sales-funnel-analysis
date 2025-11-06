

CREATE DATABASE sales_funnel_analysis;
USE sales_funnel_analysis;
CREATE TABLE client_campaigns (
    client_id INT,
    campaign_id INT,
    campaign_type VARCHAR(50),
    impressions INT,
    clicks INT,
    proposals_sent INT,
    proposals_accepted INT,
    session_date DATE,
    revenue DECIMAL(10,2),
    region VARCHAR(20)
);
INSERT INTO client_campaigns VALUES
(1, 101, 'Email Campaign', 300, 15, 3, 2, '2024-11-01', 20000, 'North'),
(1, 102, 'Organic Search', 250, 12, 2, 1, '2024-11-02', 10000, 'North'),
(2, 103, 'Paid Ads', 200, 10, 2, 1, '2024-11-03', 10000, 'South'),
(2, 104, 'Social Media', 150, 8, 1, 1, '2024-11-04', 10000, 'South'),
(3, 105, 'Email Campaign', 280, 14, 3, 2, '2024-11-05', 20000, 'East'),
(1, 106, 'Organic Search', 220, 11, 2, 1, '2024-11-06', 10000, 'North'),
(3, 107, 'Paid Ads', 210, 10, 2, 1, '2024-11-07', 10000, 'East'),
(1, 108, 'Email Campaign', 310, 16, 3, 2, '2024-11-08', 20000, 'North'),
(2, 109, 'Organic Search', 240, 12, 2, 1, '2024-11-09', 10000, 'South'),
(3, 110, 'Social Media', 190, 9, 2, 1, '2024-11-10', 10000, 'East'),
(1, 111, 'Paid Ads', 270, 14, 3, 2, '2024-11-11', 20000, 'North'),
(2, 112, 'Email Campaign', 260, 13, 2, 1, '2024-11-12', 10000, 'South'),
(3, 113, 'Organic Search', 230, 11, 2, 1, '2024-11-13', 10000, 'East'),
(1, 114, 'Social Media', 200, 10, 2, 1, '2024-11-14', 10000, 'North'),
(1, 115, 'Email Campaign', 300, 15, 6, 4, '2024-11-15', 40000, 'North'),
(2, 116, 'Organic Search', 250, 12, 5, 3, '2024-11-16', 30000, 'South'),
(3, 117, 'Paid Ads', 200, 10, 4, 3, '2024-11-17', 30000, 'East'),
(1, 118, 'Social Media', 150, 8, 3, 2, '2024-11-18', 20000, 'North'),
(2, 119, 'Email Campaign', 280, 14, 5, 3, '2024-11-19', 30000, 'South'),
(3, 120, 'Organic Search', 220, 11, 4, 3, '2024-11-20', 30000, 'East'),
(1, 121, 'Paid Ads', 210, 10, 4, 3, '2024-11-21', 30000, 'North'),
(1, 122, 'Email Campaign', 310, 16, 6, 4, '2024-11-22', 40000, 'North'),
(2, 123, 'Organic Search', 240, 12, 5, 3, '2024-11-23', 30000, 'South'),
(3, 124, 'Social Media', 190, 9, 3, 2, '2024-11-24', 20000, 'East'),
(1, 125, 'Paid Ads', 270, 14, 5, 4, '2024-11-25', 40000, 'North'),
(2, 126, 'Email Campaign', 260, 13, 5, 3, '2024-11-26', 30000, 'South'),
(3, 127, 'Organic Search', 230, 11, 4, 3, '2024-11-27', 30000, 'East'),
(1, 128, 'Social Media', 200, 10, 4, 3, '2024-11-28', 30000, 'North'),
(2, 129, 'Paid Ads', 220, 11, 4, 3, '2024-11-29', 30000, 'South'),
(3, 130, 'Email Campaign', 240, 12, 5, 3, '2024-11-30', 30000, 'East');

SELECT * FROM client_campaigns;
/*Dashboard View*/
	SELECT 
    COUNT(*) AS total_campaigns,
    SUM(impressions) AS total_impressions,
    SUM(clicks) AS total_clicks,
    SUM(proposals_sent) AS total_proposals,5
    SUM(proposals_accepted) AS total_deals,
    SUM(revenue) AS total_revenue
FROM client_campaigns;

/*conversion rate at each funnel*/
SELECT 
    'Impressions to Clicks' AS conversion_stage,
    SUM(impressions) AS entering,
    SUM(clicks) AS leaving,
    ROUND(SUM(clicks) / SUM(impressions) * 100, 2) AS conversion_rate_pct
FROM client_campaigns

UNION ALL

SELECT 
    'Clicks to Proposals',
    SUM(clicks),
    SUM(proposals_sent),
    ROUND(SUM(proposals_sent) / SUM(clicks) * 100, 2)
FROM client_campaigns

UNION ALL

SELECT 
    'Proposals to Deals',
    SUM(proposals_sent),
    SUM(proposals_accepted),
    ROUND(SUM(proposals_accepted) / SUM(proposals_sent) * 100, 2)
FROM client_campaigns;

--  BEFORE vs AFTER COMPARISON 
SELECT 
    CASE 
        WHEN session_date <= '2024-11-14' THEN 'Before Optimization'
        ELSE 'After Optimization'
    END AS phase,
    SUM(clicks) AS total_clicks,
    SUM(proposals_sent) AS total_proposals,
    ROUND(SUM(proposals_sent) / SUM(clicks) * 100, 2) AS proposal_conversion_pct,
    SUM(proposals_accepted) AS total_deals,
    ROUND(SUM(proposals_accepted) / SUM(proposals_sent) * 100, 2) AS close_rate_pct,
    SUM(revenue) AS total_revenue
FROM client_campaigns
GROUP BY CASE 
    WHEN session_date <= '2024-11-14' THEN 'Before Optimization'
    ELSE 'After Optimization'
END
ORDER BY CASE WHEN phase = 'Before Optimization' THEN 1 ELSE 2 END;

-- Campaign Performance by Type
SELECT 
    campaign_type,
    COUNT(*) AS num_campaigns,
    SUM(proposals_sent) AS total_proposals,
    ROUND(SUM(proposals_sent) / SUM(clicks) * 100, 2) AS proposal_conversion_pct,
    SUM(proposals_accepted) AS total_deals,
    ROUND(SUM(proposals_accepted) / SUM(proposals_sent) * 100, 2) AS close_rate_pct,
    SUM(revenue) AS total_revenue
FROM client_campaigns
GROUP BY campaign_type
ORDER BY total_revenue DESC;

-- week by week Performance 
SELECT 
    CASE 
        WHEN session_date BETWEEN '2024-11-01' AND '2024-11-07' THEN 'Week 1 (Nov 1-7)'
        WHEN session_date BETWEEN '2024-11-08' AND '2024-11-14' THEN 'Week 2 (Nov 8-14)'
        WHEN session_date BETWEEN '2024-11-15' AND '2024-11-21' THEN 'Week 3 (Nov 15-21)'
        ELSE 'Week 4 (Nov 22-30)'
    END AS week,
    SUM(clicks) AS weekly_clicks,
    SUM(proposals_sent) AS weekly_proposals,
    ROUND(SUM(proposals_sent) / SUM(clicks) * 100, 2) AS proposal_conversion_pct,
    SUM(proposals_accepted) AS weekly_deals,
    SUM(revenue) AS weekly_revenue
FROM client_campaigns
GROUP BY CASE 
    WHEN session_date BETWEEN '2024-11-01' AND '2024-11-07' THEN 'Week 1 (Nov 1-7)'
    WHEN session_date BETWEEN '2024-11-08' AND '2024-11-14' THEN 'Week 2 (Nov 8-14)'
    WHEN session_date BETWEEN '2024-11-15' AND '2024-11-21' THEN 'Week 3 (Nov 15-21)'
    ELSE 'Week 4 (Nov 22-30)'
END
ORDER BY CASE 
    WHEN week = 'Week 1 (Nov 1-7)' THEN 1
    WHEN week = 'Week 2 (Nov 8-14)' THEN 2
    WHEN week = 'Week 3 (Nov 15-21)' THEN 3
    ELSE 4
END;
-- befor/after phase 
SELECT 
    CASE 
        WHEN session_date <= '2024-11-14' THEN 'Before Optimization'
        ELSE 'After Optimization'
    END AS phase,
    SUM(proposals_sent) AS total_proposals,
    SUM(proposals_accepted) AS total_deals,
    ROUND(SUM(proposals_accepted) / SUM(proposals_sent) * 100, 2) AS close_rate_pct,
    ROUND(SUM(revenue) / SUM(proposals_accepted), 2) AS avg_deal_value
FROM client_campaigns
GROUP BY CASE 
    WHEN session_date <= '2024-11-14' THEN 'Before Optimization'
    ELSE 'After Optimization'
END;

--  Summary Dashboard - All Key Metrics
SELECT 
    COUNT(*) AS total_campaigns,
    SUM(impressions) AS total_impressions,
    SUM(clicks) AS total_clicks,
    ROUND(SUM(clicks) / SUM(impressions) * 100, 2) AS overall_ctr_pct,
    SUM(proposals_sent) AS total_proposals,
    ROUND(SUM(proposals_sent) / SUM(clicks) * 100, 2) AS overall_proposal_conversion_pct,
    SUM(proposals_accepted) AS total_deals,
    ROUND(SUM(proposals_accepted) / SUM(proposals_sent) * 100, 2) AS overall_close_rate_pct,
    SUM(revenue) AS total_revenue,
    ROUND(SUM(revenue) / SUM(proposals_accepted), 2) AS avg_deal_value,
    COUNT(DISTINCT region) AS num_regions,
    COUNT(DISTINCT campaign_type) AS num_campaign_types
FROM client_campaigns;

---





