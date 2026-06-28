USE BayutIntelligence;
SELECT * FROM raw_listings LIMIT 10;

CREATE OR REPLACE VIEW vw_clean_listings AS

SELECT 
    listing_id,
    price_sar,
    TRIM(SUBSTRING_INDEX(location, ',', -1)) AS city,
    TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(location, ',', -2), ',', 1)) AS district,
    CASE 
        WHEN raw_text_dump LIKE '%Villa%' THEN 'Villa'
        WHEN raw_text_dump LIKE '%Townhouse%' THEN 'Townhouse'
        WHEN raw_text_dump LIKE '%Penthouse%' THEN 'Penthouse'
        WHEN raw_text_dump LIKE '%Floor%' THEN 'Full Floor'
        ELSE 'Apartment' 
    END AS property_type,
    source,
    scrape_date
    FROM 
    raw_listings
    WHERE 
    price_sar IS NOT NULL 
    AND price_sar > 0;
    
    SELECT * FROM vw_clean_listings LIMIT 10;