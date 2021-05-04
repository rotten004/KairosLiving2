/*CHANGE*/
INSERT OVERWRITE INTO dv.hub_buyer
WITH dtls AS (
    SELECT 'FORTRESS' AS buyer_name, 'RENTAL' AS buyer_type
    UNION ALL
    SELECT 'FORTRESS' AS buyer_name, 'RENTAL' AS buyer_type
)
SELECT SHA1(CONCAT_WS('-',buyer_name,buyer_type)), CONCAT_WS('-',buyer_name, buyer_type), buyer_name, buyer_type, current_timestamp(), current_user(), -1, SHA1(CONCAT_WS('|',buyer_name, buyer_type))
  FROM dtls
;

/*ROLLBACK*/
TRUNCATE TABLE dv.hub_buyer;