/*CHANGE*/

CREATE OR REPLACE VIEW DATAHUB_ETL.VW_PROPERTY_SYNC_RENTLY AS
SELECT
    UPPER(KL_PROPERTY.YARDI_ID) AS tag,
    PROPBUT_LISTING.DESCRIPTIONHEADER AS heading,
    CASE
        WHEN KL_PROPERTY.PROPERTY_TYPE IN ('Townhouse', 'Duplex', 'Multi') THEN 2
        ELSE 1
    END AS type,
    CONCAT(
        KL_PROPERTY.ADDRESS,
        ' ',
        KL_PROPERTY.CITY,
        ', ',
        KL_PROPERTY.STATE,
        ' ',
        KL_PROPERTY.ZIPCODE
    ) AS address,
    UNIT.SRENT AS rent,
    NULL AS deposit,
    KL_PROPERTY.BEDROOMS AS bedrooms,
    KL_PROPERTY.BATHROOMS AS bathrooms,
    PROPBUT_LISTING.PETSOK AS pets,
    KL_PROPERTY.SQUARE_FEET AS size,
    CONCAT(
        PROPBUT_LISTING.DESCRIPTIONBODY,
        ' ',
        PROPBUT_LISTING.DESCRIPTIONDISCLAIMER
    ) AS description,
    NULL AS images,
    PROPBUT_LISTING.LOCKBOX AS lockbox,
    NULL AS lockbox_instruction,
    SFHMARKET.SCODE AS market_id,

    CASE
        WHEN PROPBUT_LISTING.listingstatus IS NULL THEN 'false'
        WHEN PROPBUT_LISTING.listingstatus = 'Off Market' THEN 'false'
        WHEN PROPBUT_LISTING.listingstatus = 'Auto Showing' THEN 'false'
        WHEN PROPBUT_LISTING.listingstatus = 'Waitlist' THEN 'true'
        WHEN PROPBUT_LISTING.listingstatus = 'Waitlist (Unmarketed)' THEN 'true'
    END AS prelease,

    CASE
        WHEN PROPBUT_LISTING.listingstatus IS NULL THEN 'false'
        WHEN PROPBUT_LISTING.listingstatus = 'Off Market' THEN 'false'
        WHEN PROPBUT_LISTING.listingstatus = 'Auto Showing' THEN 'true'
        WHEN PROPBUT_LISTING.listingstatus = 'Waitlist' THEN 'true'
        WHEN PROPBUT_LISTING.listingstatus = 'Waitlist (Unmarketed)' THEN 'false'
    END AS active,

    'leasing@kairosliving.com' AS agent_email,
    '847-616-8202' AS agent_phone,

    CASE
        WHEN UNITS.FINDIGS_UNIT_ID IS NOT NULL THEN CONCAT('https://rent.findigs.com/', FINDIGS_UNIT_ID)
        WHEN RTRIM(ATTRIBUTES.SUBGROUP29) = '.findigg' THEN 'https://rent.findigs.com/0589b10e-06de-4bbd-a6cc-a40e5a5bee6c'
        WHEN RTRIM(ATTRIBUTES.SUBGROUP29) = '.findigs' THEN 'https://rent.findigs.com/ba513318-90c8-4bb1-8f03-925d97a0c186'
    END AS application_url,

    PROPBUT_LISTING.READYDATE AS available_date,
    PROPBUT_LISTING.VIDEOURL AS video_url,

    CASE
        WHEN PROPBUT_LISTING.SPECIALOFFERS = 'Yes' THEN 'true'
        ELSE 'false'
    END AS special_offer,

    CASE
        WHEN PROPBUT_LISTING.SPECIALOFFERS = 'Yes' THEN PROPBUT_LISTING.SPECIALOFFERDESCRIPTION
        ELSE NULL
    END AS special_offer_description,

    CASE
        WHEN PROPBUT_LISTING.SPECIALOFFERS = 'Yes' THEN PROPBUT_LISTING.SPECIALOFFEREXPIRATION
        ELSE NULL
    END AS special_offer_end_date,

    PROPBUT_LISTING.AMENITIES AS amenities,
    NULL AS rental_fees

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

LEFT JOIN RAW_YARDI.SFHUNITDET TechFee 
    ON TECHFEE.hmarket = SFHHOME.HMARKET
    AND TECHFEE.HACCT = 392
    AND TECHFEE.DAMOUNT <> 0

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