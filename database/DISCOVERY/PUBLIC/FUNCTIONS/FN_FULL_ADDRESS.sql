CREATE OR REPLACE FUNCTION public.fn_full_address(address_1 string, 
                             address_2 string,
                             city string,
                             state_code string,
                             zip string)
RETURNS string
-- convert to upper?
-- exclude if zip is bad? current just returning with a '-' at the end
-- what if state is not a code but a name?
AS
$$
    REPLACE(TRIM(address_1),' ','-')
    || DECODE(NVL(TRIM(address_2),''),'','','-')
    || DECODE(NVL(TRIM(address_2),''),'','',REPLACE(TRIM(address_2),' ','-'))
    || '-'
    || REPLACE(TRIM(city),' ','-')
    || '-'
    || TRIM(state_code)
    || '-'
    || NVL(zip,'')
$$
;