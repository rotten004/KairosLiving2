/*CHANGE*/
CREATE OR REPLACE FUNCTION utility.fn_housecanary_url(addr_1 VARCHAR, addr_2 VARCHAR, zip VARCHAR)
/* Returns the house canary url for a property*/
RETURNS VARCHAR
LANGUAGE SQL 
AS 
'REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(
    CONCAT(\'https://pexp.housecanary.com/search?\', 
           \'street_address=\',
           REPLACE(TRIM(CONCAT_WS(\'%20\',addr_1,NVL(addr_2,\'\'))),\' \',\'%20\'),
           \'&zipcode=\', zip::STRING
          ),
    \'Road\', \'Rd\'), \'Avenue\', \'Ave\'), \'Street\', \'St\'), \'Lane\', \'LN\'), \'Trail\', \'Trl\'), \'Circle\', \'Cir\'), \'Place\', \'PL\'), \'Court\', \'Ct\'), \'Drive\', \'Dr\'),\'Northeast\', \'NE\'), \'Northwest\', \'NW\'), \'Southeast\', \'SE\'), \'southwest\', \'southwest\'), \'North\', \'N\'), \'South\', \'S\'), \'West\', \'W\'), \'East\', \'E\')'
;  

/*ROLLBACK*/
DROP FUNCTION IF EXISTS utility.fn_housecanary_url( VARCHAR,  VARCHAR,  VARCHAR);