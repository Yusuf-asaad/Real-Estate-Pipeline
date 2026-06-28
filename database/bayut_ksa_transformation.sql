USE BayutIntelligence;
CREATE OR REPLACE VIEW vw_clean_listings AS
SELECT 
    listing_id,
    CAST(
        REPLACE(TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(raw_text_dump, '|', 3), '|', -1)), ',', '') 
        AS DECIMAL(12,2)
    ) AS price_sar,
    TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(raw_text_dump, '|', 4), '|', -1)) AS property_type,
    CAST(TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(raw_text_dump, '|', 5), '|', -1)) AS UNSIGNED) AS bedrooms,
    CAST(TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(raw_text_dump, '|', 6), '|', -1)) AS UNSIGNED) AS bathrooms,
	CAST(
        REPLACE(TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(raw_text_dump, '|', 8), '|', -1)), 'Sq. M.', '') 
        AS UNSIGNED
    ) AS area_sqm,
    TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(raw_text_dump, '|', 10), '|', -1)) AS full_location,
    TRIM(SUBSTRING_INDEX(TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(raw_text_dump, '|', 10), '|', -1)), ',', -1)) AS city,
    TRIM(SUBSTRING_INDEX(TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(raw_text_dump, '|', 10), '|', -1)), ',', 1)) AS district
    FROM raw_listings
    WHERE LENGTH(raw_text_dump) - LENGTH(REPLACE(raw_text_dump, '|', '')) >= 9;
    SELECT * FROM vw_clean_listings LIMIT 10;