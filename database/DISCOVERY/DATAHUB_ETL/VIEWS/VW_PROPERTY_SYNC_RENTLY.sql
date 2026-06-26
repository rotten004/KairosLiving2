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
	IMAGES_TEST,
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

SELECT * EXCLUDE (RN)
FROM (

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
        CASE
            WHEN IFNULL(PBL.LISTINGSTATUS,'Off Market') IN('Off Market','Inventory Control')
                THEN 'unassign'
            ELSE PD.HUB_SERIAL_NUMBER
        END AS LOCKBOX,

        PBL.ACCESSINSTRUCTION AS LOCKBOX_INSTRUCTION,

        /* Market ID */
        NULL AS MARKET_ID,

        /* Prelease */
        CASE
            WHEN PBL.LISTINGSTATUS IN ('Waitlist', 'Waitlist (Unmarketed)')
                THEN true
            ELSE false
        END AS PRELEASE,

        /* Active */
        CASE
            WHEN PBL.LISTINGSTATUS IN ('Auto Showing', 'Waitlist')
                THEN true
            ELSE false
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

        /* AVAILABLE_DATE */

        CASE
    WHEN PBL.READYDATE IS NOT NULL THEN
        OBJECT_CONSTRUCT(
            'year', YEAR(PBL.READYDATE),
            'month', MONTH(PBL.READYDATE),
            'day', DAY(PBL.READYDATE)
        )
    ELSE NULL
END AS AVAILABLE_DATE,

        /* Video */
        COALESCE(
            IM.SEEKER360ASSETS_WALKTHROUGHURL,
            RL.VIDEO_URL
        ) AS VIDEO_URL,

        CASE
            WHEN PBL.SPECIALOFFERS = 'Yes'
                THEN true
            ELSE false
        END AS SPECIAL_OFFER,

        CASE
            WHEN PBL.SPECIALOFFERS = 'Yes'
                THEN PBL.SPECIALOFFERDESCRIPTION
            ELSE NULL
        END AS SPECIAL_OFFER_DESCRIPTION,

        CASE
    WHEN PBL.SPECIALOFFERS = 'Yes'
         AND PBL.SPECIALOFFEREXPIRATION IS NOT NULL
        THEN TO_VARCHAR(
            TO_DATE(PBL.SPECIALOFFEREXPIRATION),
            'YYYY-MM-DD'
        )
    ELSE NULL
END AS SPECIAL_OFFER_END_DATE,

        /* Amenities */
        ARRAY_COMPACT(
            SPLIT(
                NULLIF(
                    CASE 
                        WHEN COALESCE(PBL.COMMUNITYAMENITIES, '') != '' 
                             AND COALESCE(PBL.IMPORTEDAMENITIES, '') != '' 
                            THEN CONCAT(
                                COALESCE(PBL.AMENITIES, ''),
                                ',',
                                PBL.COMMUNITYAMENITIES,
                                ',',
                                PBL.IMPORTEDAMENITIES
                            )

                        WHEN COALESCE(PBL.COMMUNITYAMENITIES, '') != '' 
                            THEN CONCAT(
                                COALESCE(PBL.AMENITIES, ''),
                                ',',
                                PBL.COMMUNITYAMENITIES
                            )

                        WHEN COALESCE(PBL.IMPORTEDAMENITIES, '') != '' 
                            THEN CONCAT(
                                COALESCE(PBL.AMENITIES, ''),
                                ',',
                                PBL.IMPORTEDAMENITIES
                            )

                        ELSE COALESCE(PBL.AMENITIES, '')
                    END,
                    ''
                ),
                ','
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
                            'PRICE_TYPE', OBJECT_CONSTRUCT(
                                'TYPE', 'flat_fee',
                                'PRICE', TF.DAMOUNT
                            ),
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
                            'PRICE_TYPE', OBJECT_CONSTRUCT(
                                'TYPE', 'flat_fee',
                                'PRICE', PMF.DAMOUNT
                            ),
                            'FREQUENCY', 'monthly',
                            'REFUND', 'non_refundable',
                            'REQUIREMENT', 'mandatory'
                        )
                END,

                /* Utilities Admin Fee */
                OBJECT_CONSTRUCT(
                    'FEE_TYPE', 'utilities_admin_fee',
                    'PER_ITEM', false,
                    'PRICE_TYPE', OBJECT_CONSTRUCT(
                        'TYPE', 'flat_fee',
                        'PRICE', 11.99
                    ),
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
                            'PRICE_TYPE', OBJECT_CONSTRUCT(
                                'TYPE', 'flat_fee',
                                'PRICE', MIF.DAMOUNT
                            ),
                            'FREQUENCY', 'move_in',
                            'REFUND', 'non_refundable',
                            'REQUIREMENT', 'mandatory'
                        )
                END
            )
        ) AS RENTAL_FEES,

        /* FINAL DEDUPE */
        ROW_NUMBER() OVER (
            PARTITION BY UPPER(KP.YARDI_ID)
            ORDER BY PBL.READYDATE DESC NULLS LAST
        ) AS RN

    FROM RAW_YARDI.KL_PROPERTY KP

    /* PROPBUT LISTING DEDUPED */
    LEFT JOIN (
        SELECT *
        FROM (
            SELECT
                PBL.*,
                ROW_NUMBER() OVER (
                    PARTITION BY PBL.HCODE
                    ORDER BY PBL.READYDATE DESC
                ) AS RN
            FROM RAW_YARDI.PROPBUT_LISTING PBL
        )
        WHERE RN = 1
    ) PBL
        ON PBL.HCODE = KP.HPROPERTY

    LEFT JOIN RAW_YARDI.SFHHOME SH
        ON SH.HPROPERTY = KP.HPROPERTY

    /* UNIT DEDUPED */
    LEFT JOIN (
        SELECT
            HPROPERTY,
            MAX(SRENT) AS SRENT
        FROM RAW_YARDI.UNIT
        GROUP BY HPROPERTY
    ) U
        ON U.HPROPERTY = KP.HPROPERTY

    LEFT JOIN RAW_YARDI.ATTRIBUTES A
        ON A.HPROP = KP.HPROPERTY

    /* PROPERTY DEVICE DEDUPED */
    LEFT JOIN (
        SELECT
            PROPERTY_ID,
            ANY_VALUE(HUB_SERIAL_NUMBER) AS HUB_SERIAL_NUMBER
        FROM DATAHUB.PROPERTY_DEVICE
        WHERE DEVICE_TYPE = 'lock'
        GROUP BY PROPERTY_ID
    ) PD
        ON PD.PROPERTY_ID = KP.HPROPERTY

    /* FINDIGS DEDUPED */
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

    /* SEEKNOW DEDUPED */
    LEFT JOIN (
        SELECT
            CUSTOMERPROVIDEDINSPECTIONIDENTIFIER,
            ANY_VALUE(SEEKER360ASSETS_WALKTHROUGHURL)
                AS SEEKER360ASSETS_WALKTHROUGHURL,
            ARRAY_AGG(DISTINCT PHOTO_URL) AS IMAGES
        FROM (
            SELECT
                UPPER(p.CUSTOMERPROVIDEDINSPECTIONIDENTIFIER)
                    AS CUSTOMERPROVIDEDINSPECTIONIDENTIFIER,
                a.SEEKER360ASSETS_WALKTHROUGHURL,
                p.PHOTO_URL
            FROM RAW_SEEKNOW.VW_ASSETS_LATEST a
            INNER JOIN RAW_SEEKNOW.VW_PHOTOS_LATEST p
                ON a.INSPECTIONID = p.INSPECTIONID
            WHERE p.SERVICETYPE = 'Rental Marketing'
              AND p.INSPECTIONSTATUS = 'complete'
        )
        GROUP BY CUSTOMERPROVIDEDINSPECTIONIDENTIFIER
    ) IM
        ON IM.CUSTOMERPROVIDEDINSPECTIONIDENTIFIER = UPPER(KP.YARDI_ID)

    /* RENTLY */
    LEFT JOIN RAW_RENTLY.URL_LISTINGS RL
        ON UPPER(KP.YARDI_ID) = UPPER(RL.YARDI_PROPERTY_CODE)

    /* TECHNOLOGY FEE DEDUPED */
    LEFT JOIN (
        SELECT
            HMARKET,
            SUM(DAMOUNT) AS DAMOUNT
        FROM RAW_YARDI.SFHUNITDET
        WHERE HACCT = 392
          AND DAMOUNT <> 0
        GROUP BY HMARKET
    ) TF
        ON TF.HMARKET = SH.HMARKET

    /* POOL MAINTENANCE FEE DEDUPED */
    LEFT JOIN (
        SELECT
            HMARKET,
            SUM(DAMOUNT) AS DAMOUNT
        FROM RAW_YARDI.SFHUNITDET
        WHERE HACCT = 409
          AND DAMOUNT <> 0
        GROUP BY HMARKET
    ) PMF
        ON PMF.HMARKET = SH.HMARKET

    /* MOVE IN FEE */
    LEFT JOIN (
        SELECT
            HMARKET,
            SUM(DAMOUNT) AS DAMOUNT
        FROM RAW_YARDI.SFHUNITDET
        WHERE HACCT IN (421, 730)
          AND DAMOUNT <> 0
        GROUP BY HMARKET
    ) MIF
        ON MIF.HMARKET = SH.HMARKET

    WHERE
        (
            IFNULL(PBL.LISTINGSTATUS, 'Off Market') <> 'Off Market'
            OR (
                KP.ACQUISITION_DATE IS NOT NULL
                AND KP.SALE_DATE IS NULL
            )
        )
)
WHERE RN = 1;
    
/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_PROPERTY_SYNC_RENTLY;