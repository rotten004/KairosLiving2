/*CHANGE*/
CREATE OR REPLACE TABLE GOOGLE.TEMP_CLEAN_ADDRESSES AS 
with addresses as (
    select distinct address_full 
    from zillow.zestimates where is_current = true 
        union
    select distinct address_full_id as address_full 
    from offmarket_zestimate.offmarket_zestimate where is_current = true 
        union
    select distinct formatted_address_id as address_full
    from melissa.lookup_property where is_current = true 
          union
    select distinct address_full
    from housecanary.census where is_current = true 
          union
    select distinct address_full
    from housecanary.flood where is_current = true 
          union
    select distinct address_full
    from housecanary.ltv_details where is_current = true 
          union
    select distinct address_full
    from housecanary.property_details where is_current = true 
          union
    select distinct address_full
    from housecanary.rental_value where is_current = true 
          union
    select distinct address_full
    from housecanary.value where is_current = true 
),
no_formatted as (
    select distinct a.address_full 
    from addresses as a 
    left join google.clean_address as c on c.formatted_address_id = a.address_full where c.formatted_address_id is null 
)
select distinct c.formatted_address_id
from no_formatted as n 
join google.clean_address as c on c.original_address_id = n.address_full 
;

UPDATE GOOGLE.CLEAN_ADDRESS 
SET IS_PROCESSED = FALSE 
WHERE FORMATTED_ADDRESS_ID IN (SELECT FORMATTED_ADDRESS_ID FROM GOOGLE.TEMP_CLEAN_ADDRESSES)
;

DROP TABLE IF EXISTS GOOGLE.TEMP_CLEAN_ADDRESSES;

/*ROLLBACK*/
SELECT 1;