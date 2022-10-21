/*CHANGE*/
CREATE OR REPLACE VIEW dm_etl.vw_dim_employee AS 
WITH cte AS (
    SELECT UPPER(TRIM(semail))          AS email 
      FROM raw_yardi.person 
     WHERE ipersontype = 79 AND semail IS NOT NULL 

  UNION 
  
    SELECT UPPER(TRIM(email))           AS email 
      FROM raw_rently.agent_details 
     WHERE email IS NOT NULL 
            
  UNION
  
    SELECT UPPER(TRIM(contact_email))   AS email 
      FROM raw_freshdesk.agents 
     WHERE contact_email IS NOT NULL  
            
  UNION
  
    SELECT UPPER(TRIM(emailaddress))    AS email 
      FROM raw_incontact.agents 
     WHERE emailaddress IS NOT NULL 
)
SELECT cte.email                                                AS Employee_Email 
      ,ic.apikey                                                AS api_key 
      ,ye.hcateg                                                AS category 
      ,COALESCE(yp.dtcreated
               ,fd.contact_created_at
               ,ic.createDate)                                  AS create_dt 
      ,yp.husercreatedby                                        AS created_by 
      ,COALESCE(yp.sfirstname
               ,UTILITY.FN_FIRST_NAME(ra.fullname)
               ,UTILITY.FN_FIRST_NAME(fd.contact_name)
               ,ic.firstname)                                   AS first_name 
      ,COALESCE(ye.dthiredate,ic.hireDate)                      AS hire_dt 
      ,COALESCE(ye.dtinactive,ic.inactiveDate)                  AS inactive_dt 
      ,COALESCE(ye.binactive::BOOLEAN
               ,fd.contact_active
               ,ic.isActive)                                    AS is_active
      ,yu.adminflag::BOOLEAN                                    AS is_admin 
      ,ye.bapprover::BOOLEAN                                    AS is_approver 
      ,ic.isBillable                                            AS is_billable 
      ,yu.binterfaceuser::BOOLEAN                               AS is_interface_user 
      ,ic.locked                                                AS is_locked 
      ,ye.resident::BOOLEAN                                     AS is_resident
      ,ic.isSupervisor                                          AS is_supervisor 
      ,COALESCE(ra.last_sign_in_at
               ,fd.contact_last_login_at
               ,ic.lastLogin)                                   AS last_login_date 
      ,COALESCE(yp.ulastname
               ,UTILITY.FN_LAST_NAME(ra.fullname)
               ,UTILITY.FN_LAST_NAME(fd.contact_name)
               ,ic.lastname)                                    AS last_name
      ,yp.husermodifiedby                                       AS last_updated_by 
      ,COALESCE(yp.dtlastmodified
               ,ra.etl_inserted_date 
               ,fd.contact_updated_at
               ,ic.lastUpdated)                                 AS last_login_dt
      ,ic.AgentMaxVersion                                       AS max_version 
      ,yu.hproplist                                             AS property_list
      ,ye.huser                                                 AS system_id_yardi 
      ,ra.fullname                                              AS system_id_rently 
      ,fd.id                                                    AS system_id_freshdesk 
      ,ic.AgentID                                               AS system_id_incontact 
      ,ic.TeamID                                                AS team_id 
      ,ic.TeamName                                              AS team_name 
      ,COALESCE(ye.dttermdate,ic.TerminationDate)               AS termination_dt
      ,COALESCE(ye.huser,ic.userID)                             AS user_id 
      ,ic.crmUserName                                           AS user_name 
      ,yu.hgroup                                                AS user_type_yardi 
      ,ra.role                                                  AS user_type_rently 
      ,fd.type                                                  AS user_type_freshdesk 
      ,ic.UserType                                              AS user_type_incontact 
  FROM cte 
  LEFT JOIN raw_yardi.person         AS yp ON UPPER(TRIM(yp.semail)) = cte.email 
  LEFT JOIN raw_yardi.premployee     AS ye ON ye.hmyperson = yp.hmy
  LEFT JOIN raw_yardi.pmuser         AS yu ON yu.hmy = ye.huser 
  LEFT JOIN raw_rently.agent_details AS ra ON UPPER(TRIM(ra.email)) = cte.email 
  LEFT JOIN raw_freshdesk.agents     AS fd ON UPPER(TRIM(fd.contact_email)) = cte.email 
  LEFT JOIN raw_incontact.agents     AS ic ON UPPER(TRIM(ic.emailaddress)) = cte.email 
;

/*ROLLBACK*/
DROP VIEW IF EXISTS dm_etl.vw_dim_employee;