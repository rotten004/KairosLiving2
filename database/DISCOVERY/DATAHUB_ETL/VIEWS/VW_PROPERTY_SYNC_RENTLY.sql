/*CHANGE*/

CREATE OR REPLACE VIEW DATAHUB_ETL.VW_PROPERTY_SYNC_RENTLY (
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
) AS

SELECT
    UPPER(KP.YARDI_ID) AS TAG,

    COALESCE(PBL.DESCRIPTIONHEADER, '') AS HEADING,

    CASE
        WHEN KP.PROPERTY_TYPE IN ('Townhouse', 'Duplex', 'Multi') THEN 2
        ELSE 1
    END AS TYPE,

    CONCAT(
        KP.ADDRESS, ' ',
        KP.CITY, ', ',
        KP.STATE, ' ',
        KP.ZIPCODE
    ) AS ADDRESS,

    U.SRENT AS RENT,
    NULL AS DEPOSIT,

    KP.BEDROOMS AS BEDROOMS,
    KP.BATHROOMS AS BATHROOMS,
    PBL.PETSOK AS PETS,
    KP.SQUARE_FEET AS SIZE,

    CONCAT(
        COALESCE(PBL.DESCRIPTIONBODY, ''),
        CHAR(10),
        COALESCE(PBL.DESCRIPTIONDISCLAIMER, '')
    ) AS DESCRIPTION,

    /* Images */
    COALESCE(
        NULLIF(IM.IMAGES, ARRAY_CONSTRUCT()),
        RL.IMAGE_JSON
    ) AS IMAGES,

    /* Lockbox */
    PD.HUB_SERIAL_NUMBER AS LOCKBOX,
    PBL.ACCESSINSTRUCTION AS LOCKBOX_INSTRUCTION,

    /* Market ID */
    NULL AS MARKET_ID,

    /* Prelease */
    CASE
        WHEN PBL.LISTINGSTATUS IN ('Waitlist', 'Waitlist (Unmarketed)') THEN 'true'
        ELSE 'false'
    END AS PRELEASE,

    /* Active */
    CASE
        WHEN PBL.LISTINGSTATUS IN ('Auto Showing', 'Waitlist') THEN 'true'
        ELSE 'false'
    END AS ACTIVE,

    NULL AS AGENT_EMAIL,
    '847-616-8202' AS AGENT_PHONE,

    /* Application URL */
    CASE
        WHEN FDU.FINDIGS_UNIT_ID IS NOT NULL
            THEN CONCAT('https://rent.findigs.com/', FDU.FINDIGS_UNIT_ID)
        WHEN RTRIM(A.SUBGROUP29) = '.findigg'
            THEN 'https://rent.findigs.com/0589b10e-06de-4bbd-a6cc-a40e5a5bee6c'
        WHEN RTRIM(A.SUBGROUP29) = '.findigs'
            THEN 'https://rent.findigs.com/ba513318-90c8-4bb1-8f03-925d97a0c186'
    END AS APPLICATION_URL,

    PBL.READYDATE AS AVAILABLE_DATE,

    /* Video */
    COALESCE(
        IM.SEEKER360ASSETS_WALKTHROUGHURL,
        RL.VIDEO_URL
    ) AS VIDEO_URL,

    CASE WHEN PBL.SPECIALOFFERS = 'Yes' THEN 'true' ELSE 'false' END AS SPECIAL_OFFER,

    CASE
        WHEN PBL.SPECIALOFFERS = 'Yes'
        THEN PBL.SPECIALOFFERDESCRIPTION
        ELSE NULL
    END AS SPECIAL_OFFER_DESCRIPTION,

    CASE
        WHEN PBL.SPECIALOFFERS = 'Yes'
        THEN PBL.SPECIALOFFEREXPIRATION
        ELSE NULL
    END AS SPECIAL_OFFER_END_DATE,

    /* Amenities */
    ARRAY_COMPACT(
        ARRAY_CAT(
            SPLIT(PBL.COMMUNITYAMENITIES, ','),
            ARRAY_CAT(
                SPLIT(PBL.AMENITIES, ','),
                SPLIT(PBL.IMPORTEDAMENITIES, ',')
            )
        )
    ) AS AMENITIES,

    /* Rental Fees */
    ARRAY_COMPACT(
        ARRAY_CONSTRUCT(

            /* Technology Fee */
            CASE
                WHEN TF.DAMOUNT IS NOT NULL THEN
                    OBJECT_CONSTRUCT(
                        'FEE_TYPE', 'technology_fee',
                        'PER_ITEM', false,
                        'PRICE_TYPE', OBJECT_CONSTRUCT('TYPE','flat_fee','PRICE',TF.DAMOUNT),
                        'FREQUENCY', 'monthly',
                        'REFUND', 'non_refundable',
                        'REQUIREMENT', 'mandatory'
                    )
            END,

            /* Pool Maintenance Fee */
            CASE
                WHEN PMF.DAMOUNT IS NOT NULL THEN
                    OBJECT_CONSTRUCT(
                        'FEE_TYPE', 'pool_maintenance_fee',
                        'PER_ITEM', false,
                        'PRICE_TYPE', OBJECT_CONSTRUCT('TYPE','flat_fee','PRICE',PMF.DAMOUNT),
                        'FREQUENCY', 'monthly',
                        'REFUND', 'non_refundable',
                        'REQUIREMENT', 'mandatory'
                    )
            END,

            /* Utilities Admin Fee */
            OBJECT_CONSTRUCT(
                'FEE_TYPE', 'utilities_admin_fee',
                'PER_ITEM', false,
                'PRICE_TYPE', OBJECT_CONSTRUCT('TYPE','flat_fee','PRICE',9.99),
                'FREQUENCY', 'monthly',
                'REFUND', 'non_refundable',
                'REQUIREMENT', 'mandatory'
            ),

            /* Move In Fee */
            CASE
                WHEN MIF.DAMOUNT IS NOT NULL THEN
                    OBJECT_CONSTRUCT(
                        'FEE_TYPE', 'custom_fee',
                        'FEE_NAME', 'Move In Fee',
                        'PER_ITEM', false,
                        'PRICE_TYPE', OBJECT_CONSTRUCT('TYPE','flat_fee','PRICE',MIF.DAMOUNT),
                        'FREQUENCY', 'move_in',
                        'REFUND', 'non_refundable',
                        'REQUIREMENT', 'mandatory'
                    )
            END
        )
    ) AS RENTAL_FEES

FROM RAW_YARDI.KL_PROPERTY KP

LEFT JOIN RAW_YARDI.PROPBUT_LISTING PBL
    ON PBL.HCODE = KP.HPROPERTY

LEFT JOIN RAW_YARDI.SFHHOME SH
    ON SH.HPROPERTY = KP.HPROPERTY

LEFT JOIN RAW_YARDI.UNIT U
    ON U.HPROPERTY = KP.HPROPERTY

LEFT JOIN RAW_YARDI.ATTRIBUTES A
    ON A.HPROP = KP.HPROPERTY

LEFT JOIN DATAHUB.PROPERTY_DEVICE PD
    ON PD.PROPERTY_ID = KP.HPROPERTY

/* FINDIGS (DEDUPED) */
LEFT JOIN (
    SELECT
        UPPER(LEFT(L.PMS_UNIT_ID, 8)) AS PMS_ID,
        ANY_VALUE(L.FINDIGS_UNIT_ID) AS FINDIGS_UNIT_ID
    FROM RAW_FINDIGS_ETL.LISTINGS L
    WHERE L.LISTING_IS_PRIVATE = 'FALSE'
      AND L.LISTING_IS_ACTIVE = 'TRUE'
    GROUP BY UPPER(LEFT(L.PMS_UNIT_ID, 8))
) FDU
    ON FDU.PMS_ID = UPPER(KP.YARDI_ID)

/* SEEKNOW */
LEFT JOIN (
    SELECT
        MIN(UPPER(p.CUSTOMERPROVIDEDINSPECTIONIDENTIFIER)) AS CUSTOMERPROVIDEDINSPECTIONIDENTIFIER,
        a.SEEKER360ASSETS_WALKTHROUGHURL,
        ARRAY_AGG(p.PHOTO_URL) AS IMAGES
    FROM RAW_SEEKNOW.VW_ASSETS_LATEST a
    INNER JOIN RAW_SEEKNOW.VW_PHOTOS_LATEST p
        ON a.INSPECTIONID = p.INSPECTIONID
    WHERE p.SERVICETYPE = 'Rental Marketing'
      AND p.INSPECTIONSTATUS = 'complete'
    GROUP BY a.INSPECTIONID, a.SEEKER360ASSETS_WALKTHROUGHURL
) IM
    ON IM.CUSTOMERPROVIDEDINSPECTIONIDENTIFIER = UPPER(KP.YARDI_ID)

/* RENTLY */
LEFT JOIN RAW_RENTLY.URL_LISTINGS RL
    ON UPPER(KP.YARDI_ID) = UPPER(RL.YARDI_PROPERTY_CODE)

/* FEES */
LEFT JOIN RAW_YARDI.SFHUNITDET TF
    ON TF.hmarket = SH.HMARKET
   AND TF.HACCT = 392
   AND TF.DAMOUNT <> 0

LEFT JOIN RAW_YARDI.SFHUNITDET PMF
    ON PMF.hmarket = SH.HMARKET
   AND PMF.HACCT = 409
   AND PMF.DAMOUNT <> 0

LEFT JOIN RAW_YARDI.SFHUNITDET MIF
    ON MIF.hmarket = SH.HMARKET
   AND MIF.HACCT IN (421, 730)
   AND MIF.DAMOUNT <> 0

WHERE
    (
        IFNULL(PBL.LISTINGSTATUS, 'Off Market') <> 'Off Market'
        OR (
            KP.ACQUISITION_DATE IS NOT NULL
            AND KP.SALE_DATE IS NULL
        )
    );

/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_PROPERTY_SYNC_RENTLY;