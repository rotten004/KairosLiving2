/*CHANGE*/

create or replace view DATAHUB_ETL.VW_PROPERTY_SYNC_RENTLY(
	TAG,
	HEADING,
	TYPE,
	ADDRESS,
	RENT,
	DEPOSIT,
	BEDROOMS,
	BATHROOMS,
	PETS,
	SIZE,
	DESCRIPTION,
	IMAGES,
	LOCKBOX,
	LOCKBOX_INSTRUCTION,
	MARKET_ID,
	PRELEASE,
	ACTIVE,
	AGENT_EMAIL,
	AGENT_PHONE,
	APPLICATION_URL,
	AVAILABLE_DATE,
	VIDEO_URL,
	SPECIAL_OFFER,
	SPECIAL_OFFER_DESCRIPTION,
	SPECIAL_OFFER_END_DATE,
	AMENITIES,
	RENTAL_FEES
) as
SELECT
    /* tag */
    UPPER(KL_PROPERTY.YARDI_ID) AS "tag",
    PROPBUT_LISTING.DESCRIPTIONHEADER AS "heading",

    CASE
        WHEN KL_PROPERTY.PROPERTY_TYPE IN ('Townhouse', 'Duplex', 'Multi') THEN 2
        ELSE 1
    END AS "type",

    CONCAT(
        KL_PROPERTY.ADDRESS,
        ' ',
        KL_PROPERTY.CITY,
        ', ',
        KL_PROPERTY.STATE,
        ' ',
        KL_PROPERTY.ZIPCODE
    ) AS "address",

    UNIT.SRENT AS "rent",
    NULL AS "deposit",
    KL_PROPERTY.BEDROOMS AS "bedrooms",
    KL_PROPERTY.BATHROOMS AS "bathrooms",
    PROPBUT_LISTING.PETSOK AS "pets",
    KL_PROPERTY.SQUARE_FEET AS "size",

    CONCAT(
        PROPBUT_LISTING.DESCRIPTIONBODY,
        CHAR(10),
        PROPBUT_LISTING.DESCRIPTIONDISCLAIMER
    ) AS "description",

    /* IMAGES (SeekNow → Rently fallback) */
    COALESCE(
        NULLIF(IM.IMAGES, ARRAY_CONSTRUCT()),
        RL.IMAGE_JSON
    ) AS "images",

    PROPBUT_LISTING.LOCKBOX AS "lockbox",
    NULL AS "lockbox_instruction",

    SFHMARKET.SCODE AS "market_id",

    CASE
        WHEN PROPBUT_LISTING.listingstatus IS NULL THEN 'false'
        WHEN PROPBUT_LISTING.listingstatus = 'Off Market' THEN 'false'
        WHEN PROPBUT_LISTING.listingstatus = 'Auto Showing' THEN 'false'
        WHEN PROPBUT_LISTING.listingstatus = 'Waitlist' THEN 'true'
        WHEN PROPBUT_LISTING.listingstatus = 'Waitlist (Unmarketed)' THEN 'true'
    END AS "prelease",

    CASE
        WHEN PROPBUT_LISTING.listingstatus IS NULL THEN 'false'
        WHEN PROPBUT_LISTING.listingstatus = 'Off Market' THEN 'false'
        WHEN PROPBUT_LISTING.listingstatus = 'Auto Showing' THEN 'true'
        WHEN PROPBUT_LISTING.listingstatus = 'Waitlist' THEN 'true'
        WHEN PROPBUT_LISTING.listingstatus = 'Waitlist (Unmarketed)' THEN 'false'
    END AS "active",

    'leasing@kairosliving.com' AS "agent_email",
    '847-616-8202' AS "agent_phone",

    CASE
        WHEN UNITS.FINDIGS_UNIT_ID IS NOT NULL
            THEN CONCAT('https://rent.findigs.com/', FINDIGS_UNIT_ID)
        WHEN RTRIM(ATTRIBUTES.SUBGROUP29) = '.findigg'
            THEN 'https://rent.findigs.com/0589b10e-06de-4bbd-a6cc-a40e5a5bee6c'
        WHEN RTRIM(ATTRIBUTES.SUBGROUP29) = '.findigs'
            THEN 'https://rent.findigs.com/ba513318-90c8-4bb1-8f03-925d97a0c186'
    END AS "application_url",

    PROPBUT_LISTING.READYDATE AS "available_date",

    /* WALKTHROUGH (SeekNow → Rently fallback) */
    COALESCE(
        IM.SEEKER360ASSETS_WALKTHROUGHURL,
        RL.VIDEO_URL
    ) AS "video_url",

    CASE
        WHEN PROPBUT_LISTING.SPECIALOFFERS = 'Yes' THEN 'true'
        ELSE 'false'
    END AS "special_offer",

    CASE
        WHEN PROPBUT_LISTING.SPECIALOFFERS = 'Yes'
            THEN PROPBUT_LISTING.SPECIALOFFERDESCRIPTION
        ELSE NULL
    END AS "special_offer_description",

    CASE
        WHEN PROPBUT_LISTING.SPECIALOFFERS = 'Yes'
            THEN PROPBUT_LISTING.SPECIALOFFEREXPIRATION
        ELSE NULL
    END AS "special_offer_end_date",

    PROPBUT_LISTING.AMENITIES AS "amenities",
    ARRAY_COMPACT(
    ARRAY_CONSTRUCT(

        /* Technology Fee (Monthly) */
        CASE
            WHEN TechFee.DAMOUNT IS NOT NULL THEN
                OBJECT_CONSTRUCT(
                    'fee_type', 'technology_fee',
                    'per_item', false,
                    'price_type', OBJECT_CONSTRUCT(
                        'type', 'flat_fee',
                        'price', TechFee.DAMOUNT
                    ),
                    'frequency', 'monthly',
                    'refund', 'non_refundable',
                    'requirement', 'mandatory'
                )
        END,

        /* Pool Maintenance Fee (Monthly, Optional) */
        CASE
            WHEN PoolMaint.DAMOUNT IS NOT NULL THEN
                OBJECT_CONSTRUCT(
                    'fee_type', 'pool_maintenance_fee',
                    'per_item', false,
                    'price_type', OBJECT_CONSTRUCT(
                        'type', 'flat_fee',
                        'price', PoolMaint.DAMOUNT
                    ),
                    'frequency', 'monthly',
                    'refund', 'non_refundable',
                    'requirement', 'mandatory'
                )
        END,

        /* Administration Fee (Move-in) */
        CASE
            WHEN MoveInFee.DAMOUNT IS NOT NULL THEN
                OBJECT_CONSTRUCT(
                    'fee_type', 'administration_fee',
                    'per_item', false,
                    'price_type', OBJECT_CONSTRUCT(
                        'type', 'flat_fee',
                        'price', MoveInFee.DAMOUNT
                    ),
                    'frequency', 'move_in',
                    'refund', 'non_refundable',
                    'requirement', 'mandatory'
                )
        END
    )
) AS "rental_fees"

FROM RAW_YARDI.KL_PROPERTY

LEFT JOIN RAW_YARDI.PROPBUT_LISTING
    ON PROPBUT_LISTING.HCODE = KL_PROPERTY.HPROPERTY

LEFT JOIN RAW_YARDI.SFHHOME
    ON SFHHOME.HPROPERTY = KL_PROPERTY.HPROPERTY

LEFT JOIN RAW_YARDI.SFHMARKET
    ON SFHMARKET.hmy = SFHHOME.HMARKET

LEFT JOIN RAW_YARDI.UNIT
    ON UNIT.HPROPERTY = KL_PROPERTY.HPROPERTY

LEFT JOIN RAW_YARDI.ATTRIBUTES
    ON ATTRIBUTES.HPROP = KL_PROPERTY.HPROPERTY

LEFT JOIN RAW_FINDIGS_ETL.UNITS
    ON UPPER(LEFT(UNITS.PMS_UNIT_ID, 8)) = UPPER(KL_PROPERTY.YARDI_ID)

/* SeekNow (Primary Media Source) */
LEFT JOIN (
    SELECT
        MIN(UPPER(p.CUSTOMERPROVIDEDINSPECTIONIDENTIFIER))
            AS CUSTOMERPROVIDEDINSPECTIONIDENTIFIER,
        a.SEEKER360ASSETS_WALKTHROUGHURL,
        ARRAY_AGG(p.AI_PHOTO_PATH) AS IMAGES
    FROM RAW_SEEKNOW.VW_ASSETS_LATEST a
    INNER JOIN RAW_SEEKNOW.VW_PHOTOS_LATEST p
        ON a.INSPECTIONID = p.INSPECTIONID
    WHERE p.SERVICETYPE = 'Rental Marketing'
      AND p.INSPECTIONSTATUS = 'complete'
    GROUP BY
        a.INSPECTIONID,
        a.SEEKER360ASSETS_WALKTHROUGHURL
) IM
    ON IM.CUSTOMERPROVIDEDINSPECTIONIDENTIFIER
       = UPPER(KL_PROPERTY.YARDI_ID)

/* Rently (Fallback Media Source) */
LEFT JOIN RAW_RENTLY.URL_LISTINGS RL
    ON UPPER(KL_PROPERTY.YARDI_ID) = UPPER(RL.YARDI_PROPERTY_CODE)

/* Rental Fees */
LEFT JOIN RAW_YARDI.SFHUNITDET TechFee
    ON TechFee.hmarket = SFHHOME.HMARKET
   AND TechFee.HACCT = 392
   AND TechFee.DAMOUNT <> 0

LEFT JOIN RAW_YARDI.SFHUNITDET PoolMaint
    ON PoolMaint.hmarket = SFHHOME.HMARKET
   AND PoolMaint.HACCT = 409
   AND PoolMaint.DAMOUNT <> 0

LEFT JOIN RAW_YARDI.SFHUNITDET MoveInFee
    ON MoveInFee.hmarket = SFHHOME.HMARKET
   AND MoveInFee.HACCT = 421
   AND MoveInFee.DAMOUNT <> 0

WHERE
    (
        IFNULL(PROPBUT_LISTING.LISTINGSTATUS, 'Off Market') <> 'Off Market'
        OR (
            KL_PROPERTY.ACQUISITION_DATE IS NOT NULL
            AND KL_PROPERTY.SALE_DATE IS NULL
        )
    );

/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_PROPERTY_SYNC_RENTLY;