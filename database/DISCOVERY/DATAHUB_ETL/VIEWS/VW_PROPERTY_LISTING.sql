/*CHANGE*/

create or replace view DATAHUB_ETL.VW_PROPERTY_LISTING(
	PROPERTY_ID,
	YARDI_PROPERTY_CODE,
	MARKET_MSA,
	LISTING_STATUS,
	RENTLY_STATUS,
	MASTER_STATUS,
	PROPERTY_STATUS,
	AVAILABLE_DATE,
	ADDRESS,
	CITY,
	STATE,
	ZIP_CODE,
	RENT_PRICE,
	BEDROOMS,
	BATHROOMS,
	SQUARE_FEET,
	FENCE,
	GARAGE,
	COMMUNITY_SUBDIVISION,
	TOUR_URL,
	RENT_CAFE_URL,
	FINDIGS_URL,
	APPLICATION_URL,
	OFFER_DESCRIPTION,
	DESCRIPTION,
	IMAGES,
	FLOOR_PLANS,
	VIDEO_URL,
	LATITUDE,
	LONGITUDE,
    FLOORPLAN_MODEL
) as

WITH FLOOR_PLANS AS (
    SELECT
        CUSTOMERPROVIDEDINSPECTIONIDENTIFIER,
        ARRAY_AGG(
            OBJECT_CONSTRUCT(
                'TYPE', PROPERTY_IMAGE_TYPE,
                'URL',
                'https://sakldataservicesprod.blob.core.windows.net/' ||
                PHOTO_PATH ||
                '?sp=r&st=2026-02-17T11:35:13Z&se=2040-05-17T19:50:13Z&spr=https&sv=2024-11-04&sr=c&sig=6HLKAR%2F%2FVQfSoWaY5uZGNjhQwteOyyLANSBmq7mmk4s%3D'
            )
        ) AS FLOOR_PLANS
    FROM RAW_SEEKNOW.PHOTOS
    WHERE PROPERTY_IMAGE_TYPE LIKE 'PROPERTY_FLOOR_PLAN%'
    GROUP BY CUSTOMERPROVIDEDINSPECTIONIDENTIFIER
)

SELECT 
    p.PROPERTY_ID,
    p.YARDI_PROPERTY_CODE,
    p.MARKET_MSA,

    CASE
        WHEN p.MASTER_STATUS IN ('Marketing', 'Stabilized Marketing')
             AND rul.READY_DATE <= CURRENT_DATE()
        THEN 'Available Now'
        ELSE 'Coming Soon'
    END AS LISTING_STATUS,

    rp.STATUS_TITLE AS RENTLY_STATUS,
    p.MASTER_STATUS,
    p.PROPERTY_STATUS,
    rul.READY_DATE AS AVAILABLE_DATE,
    p.ADDRESS,
    p.CITY,
    p.STATE,
    p.ZIP_CODE,
    rp.PRICE AS RENT_PRICE,
    p.BEDROOMS,
    p.BATHROOMS,
    p.SQUARE_FEET,

    COALESCE(fc.FENCE, 'No') AS FENCE,
    COALESCE(g.GARAGE, 'No') AS GARAGE,

    p.COMMUNITY_SUBDIVISION,

    CASE
        WHEN (p.MASTER_STATUS IN ('Marketing', 'Stabilized Marketing', 'Stabilized In Repair') OR p.MASTER_STATUS IS NULL )
        
             AND rul.READY_DATE <= CURRENT_DATE()
        THEN CONCAT(rp.URL, '&btnTxt=ENTER%20PROPERTY%20YOURSELF&fromsearch=true')

        WHEN (p.MASTER_STATUS IN ('Marketing', 'Stabilized Marketing', 'Stabilized In Repair') OR p.MASTER_STATUS IS NULL )
        THEN CONCAT(rp.URL, '&btnTxt=ADD%20TO%20WAITING%20LIST&fromsearch=true')
    END AS TOUR_URL,

    NULL AS RENT_CAFE_URL,

    f.LISTING_MANAGE_URL AS FINDIGS_URL,
    f.LISTING_URL AS APPLICATION_URL,

    rul.OFFER_DESCRIPTION,
    rul.DESCRIPTION,

    rul.IMAGE_JSON AS IMAGES,

    COALESCE(fp.FLOOR_PLANS, ARRAY_CONSTRUCT()) AS FLOOR_PLANS,

    rul.VIDEO_URL,

    COALESCE(rul.LATITUDE, p.LATITUDE) AS LATITUDE,
    COALESCE(rul.LONGITUDE, p.LONGITUDE) AS LONGITUDE,
    p.FLOORPLAN as FLOORPLAN_MODEL

FROM DATAHUB.PROPERTY p

    LEFT OUTER JOIN (
        SELECT 
            PMS_UNIT_ID,
            CONCAT('https://rent.findigs.com/', FINDIGS_UNIT_ID) AS LISTING_URL,
            LISTING_MANAGE_URL
        FROM RAW_FINDIGS_ETL.LISTINGS l
        WHERE l.ETL_INSERTED_DTM = (
            SELECT MAX(ETL_INSERTED_DTM)
            FROM RAW_FINDIGS_ETL.LISTINGS
        )
        AND l.LISTING_DATE_AVAILABLE IS NOT NULL
    ) f
        ON LOWER(p.YARDI_PROPERTY_CODE) = LOWER(SPLIT_PART(f.PMS_UNIT_ID, '|', 1))

    INNER JOIN (
        SELECT *
        FROM RAW_RENTLY.PROPERTIES rp
        WHERE rp.STATUS_TITLE NOT IN ('Inactive')
        QUALIFY ROW_NUMBER() OVER (
            PARTITION BY UNIT_NUMBER
            ORDER BY CREATED_AT DESC
        ) = 1
    ) rp
        ON LOWER(p.YARDI_PROPERTY_CODE) = LOWER(rp.UNIT_NUMBER)

    LEFT OUTER JOIN (
        SELECT
            HCODE AS PROPERTY_ID,
            CASE
                WHEN LOWER(FENCEDINYARD) = 'yes' THEN 'Yes'
                ELSE 'No'
            END AS FENCE
        FROM RAW_YARDI.PROPBUT_SPECS
        WHERE LOWER(FENCEDINYARD) = 'yes'
    ) fc
        ON p.PROPERTY_ID = fc.PROPERTY_ID

    LEFT OUTER JOIN (
        SELECT
            HPROP AS PROPERTY_ID,
            CASE
                WHEN SUBGROUP6 = 'Garage' THEN 'Yes'
                ELSE 'No'
            END AS GARAGE
        FROM RAW_YARDI.ATTRIBUTES
        WHERE SUBGROUP6 = 'Garage'
    ) g
        ON p.PROPERTY_ID = g.PROPERTY_ID

    LEFT OUTER JOIN RAW_RENTLY.VW_URL_LISTINGS rul
        ON p.YARDI_PROPERTY_CODE = rul.YARDI_PROPERTY_CODE

    LEFT JOIN FLOOR_PLANS fp
        ON p.YARDI_PROPERTY_CODE = fp.CUSTOMERPROVIDEDINSPECTIONIDENTIFIER

WHERE p.PROPERTY_STATUS NOT IN (
        'Vacant Rented Not Ready',
        'Occupied No Notice',
        'Notice Rented',
        'Vacant Rented Ready'
    )
    AND p.DISPOSITION_DATE IS NULL;

/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_PROPERTY_LISTING;