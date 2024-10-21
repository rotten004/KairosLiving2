

 /*CHANGE*/
CREATE OR REPLACE FUNCTION UTILITY.FN_KL_POSITIVE_PAY_REPORT_FOR_BANK_DATES (BankCode VARCHAR(10), StartDate date, EndDate date)
RETURNS TABLE ( "Last Data Refresh" datetime,"IssueType" VARCHAR(1), "IssueAction" VARCHAR(1), "BankCode" VARCHAR(10), "ABA" VARCHAR(60), "Account" VARCHAR(34), "CheckNo" VARCHAR(16777216), "CheckAmt" NUMBER(18,2), "CheckDt" VARCHAR(16777216), "Vendor" VARCHAR(16777216))

AS
$$

Select 
        TO_TIMESTAMP_NTZ(DataRefresh.LAST_ALTERED) AS "Last Data Refresh",
       'I' as IssueType,
       'A' as IssueAction,
	   pay2.SCODE AS BankCode,
	   pay2.SBANKABA as ABA,
	   pay2.SACCTNUM as Account,
       pay2.CheckNo,
       pay2.CheckAmt,
       replace(TO_VARCHAR(pay2.CheckDt,'mm/dd/yyyy'), '/', '') as CheckDt,
	  -- pay2.PersonID,
       pay2.Vendor
from
(
    select pay.CheckNo,
           sum(pay.detamount) as CheckAmt,
           pay.CheckDt,
		   --pay.PersonID,
           pay.Vendor

           ,BANK.SCODE
		   ,BANK.SBANKABA
		   ,BANK.SACCTNUM
    from
    (
        select tr.hmy as trhmy,
			   case when p.IPERSONTYPE = 1 then rm.Residents
			else p.ULASTNAME end as Vendor,
			  -- p.UCODE as PersonID,
               tr.uref as InvNmbr,
               tr.stotalamount as InvAmt,
               tr.samountpaid as AmtPd,
               tr.upostdate as PostMo,
               tr.sdateoccurred as InvDate,
               tr.snotes as TrNotes,
               c.scode as CompanyID,
               prf.scode as FundingEntity,
               d.*
        from RAW_YARDI.trans tr
            left join RAW_YARDI.company c
                on tr.hcompany = c.hmy
            left join RAW_YARDI.property prf
                on tr.hfunding = prf.hmy
            join RAW_YARDI.person p
                on tr.hperson = p.hmy
            left outer join 
					(SELECT tenant.hmyperson
					,LISTAGG(CONCAT(First_Name, ' ',Last_Name),', ') Residents
					FROM RAW_YARDI.KL_ROOMMATES 
					LEFT OUTER JOIN RAW_YARDI.tenant on tenant.scode = KL_ROOMMATES.Resident_ID
					GROUP BY tenant.hmyperson) rm on rm.hmyperson = p.hmy 
                
            join
            (
                select p.scode as PropID,
                       d.hinvorrec,
                       acct.scode as AcctCode,
                       acct.sdesc as AcctName,
                       d.samount as DetAmount,
                       d.snotes as DetNotes,
                       d.hchkorchg,
                       bank.scode as BankCode,
                       tr2.uref as CheckNo,
                       tr2.sdateoccurred as CheckDt
                from RAW_YARDI.detail d
                    join RAW_YARDI.property p
                        on d.hprop = p.hmy
                    join RAW_YARDI.acct
                        on d.hacct = acct.hmy
                    join RAW_YARDI.bank
                        on d.hbank = bank.hmy
                    left join RAW_YARDI.trans tr2
                        on d.hchkorchg = tr2.hmy
            ) as d
                on tr.hmy = d.hinvorrec
        where tr.itype = 3
    ) as pay
    LEFT OUTER JOIN RAW_YARDI.BANK ON UPPER(TRIM(BANK.SCODE))  = UPPER(TRIM(pay.BankCode))
    where pay.CheckDt is not null
          and UPPER(TRIM(pay.BankCode)) IN (UPPER(TRIM(BankCode)))
    group by pay.CheckNo,
             pay.CheckDt,
			 --pay.PersonID,
             pay.Vendor

           ,BANK.SBANKABA
		   ,BANK.SACCTNUM 
		   ,BANK.SCODE
) as pay2
    LEFT OUTER JOIN
    (SELECT MAX(LAST_ALTERED) AS LAST_ALTERED
              FROM INFORMATION_SCHEMA."TABLES"
              WHERE TABLE_CATALOG = CURRENT_DATABASE()
              AND TABLE_SCHEMA = CURRENT_SCHEMA()) DataRefresh ON 1=1

where pay2.CheckDt
between StartDate and EndDate

$$; 


/*ROLLBACK*/
DROP FUNCTION IF EXISTS UTILITY.FN_KL_POSITIVE_PAY_REPORT_FOR_BANK_DATES (VARCHAR(10), date, date);