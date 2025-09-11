/*CHANGE*/
TRUNCATE RAW_FIVE9_ETL.CONSENT_GROUPS;
INSERT INTO RAW_FIVE9_ETL.CONSENT_GROUPS (
    CONSENT_GROUP_NAME,
    CONSENT_GROUP_ID,
    ASSOCIATED_NUMBERS,
    ASSOCIATED_CAMPAIGNS,
    DIGITAL_SKILL
)
VALUES
('Default', '9a7289a3-37d0-4378-9244-198e93fcbb6b', NULL, NULL, NULL),
('Marketing', 'cc6ddf35-e8a1-4609-a6b3-45a0cd022a5b', '312-300-6466', 'Leasing SMS OB', 'Leasing SMS'),
('Informational', '54e3f446-9c87-4067-b816-41b0c505269e', '312-300-6464', 'Property Management SMS OB', 'Management SMS'),
('Direct & Human Driven', '9a11c5d3-6354-40e0-991c-21d2d94359c5', '833-202-0604', 'Kairos Main SMS OB', 'General SMS'),
('Partner Facing', '4b090bdb-3a7b-46fe-ae3d-6645cb9623af', '312-300-6468', 'Evictions Direct SMS OB; Maintenance Vendor SMS OB', 'Eviction Direct SMS; Vendors SMS'),
('Emergency', '3debb5ce-5082-4245-9613-d918a11eeea5', NULL, 'Emergency SMS OB', 'El Heffe SMS');

/*ROLLBACK*/