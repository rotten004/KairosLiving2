/*CHANGE*/

create or replace view DATAHUB_ETL.VW_LEASE_SEGMENT(
	LEASE_SEGMENT_KEY,
	PROPERTY_KEY,
	PROPERTY_ID,
	YARDI_PROPERTY_CODE,
	RESIDENT_KEY,
	RESIDENT_ID,
	LEASE_KEY,
	LEASE_ID,
	LEASE_SEGMENT_NUMBER,
	LEASE_SEGMENT_START_DATE,
	LEASE_SEGMENT_END_DATE,
	MONTHLY_RENT_CHARGED,
	MONTHLY_AMENITIES_CHARGED,
	AVG_MONTHLY_CONCESSIONS_CHARGED,
	AVG_MONTHLY_PET_RENT_CHARGED,
	AVG_MONTHLY_SHORT_TERM_LEASE_FEES_CHARGED,
	AVG_MONTH_TO_MONTH_CHARGES_CHARGED
) as
select LEASE_SEGMENT_KEY,
	PROPERTY_KEY,
	PROPERTY_ID,
	YARDI_PROPERTY_CODE,
	RESIDENT_KEY,
	RESIDENT_ID,
	LEASE_KEY,
	LEASE_ID,
    row_number() over (partition by PROPERTY_ID order by LEASE_SEGMENT_START_DATE) as LEASE_SEGMENT_NUMBER,
	LEASE_SEGMENT_START_DATE,
	LEASE_SEGMENT_END_DATE,
    MONTHLY_RENT_CHARGED,
	MONTHLY_AMENITIES_CHARGED,
	AVG_MONTHLY_CONCESSIONS_CHARGED,
	AVG_MONTHLY_PET_RENT_CHARGED,
	AVG_MONTHLY_SHORT_TERM_LEASE_FEES_CHARGED,
	AVG_MONTH_TO_MONTH_CHARGES_CHARGED
from
(
select  distinct 
        HASH(b.property_id ||''|| b.resident_id ||''|| coalesce(lease.lease_id,lease.resident_ID) ||''|| b.start_date ) as LEASE_SEGMENT_KEY,
        b.property_key as PROPERTY_KEY,
        b.property_id as PROPERTY_ID,
        prop.SCODE as YARDI_PROPERTY_CODE,
        b.resident_key as RESIDENT_KEY,
        b.resident_id as RESIDENT_ID,
        hash(lease.lease_id) as lease_key,
        lease.lease_id as lease_id,
		b.start_date as LEASE_SEGMENT_START_DATE,
        b.end_date as LEASE_SEGMENT_END_DATE,
        --row_number() over (partition by b.property_id order by b.start_date) as LEASE_SEGMENT_NUMBER,
        b.charge_amount as MONTHLY_RENT_CHARGED,
        trunc(sum(b1.Amenity_charges) over (partition by b.property_key,b.resident_key,b.end_date order by b.property_key)/ 
        round(months_between(b.end_date,b.start_date) ),2 )  as MONTHLY_AMENITIES_CHARGED,
        trunc(sum(c.conc) over (partition by b.property_key,b.resident_key,b.end_date order by b.property_key)/ 
        round(months_between(b.end_date,b.start_date) ),2 )  as AVG_MONTHLY_CONCESSIONS_CHARGED,
        trunc(sum(pr.pet_rent) over (partition by b.property_key,b.resident_key order by b.property_key)/
        round(months_between(b.end_date,b.start_date) ),2 ) as AVG_MONTHLY_PET_RENT_CHARGED, 
        trunc(sum(mtm.mtm_rent) over (partition by b.property_key,b.resident_key order by b.property_key)/
        round(months_between(b.end_date,b.start_date) ),2 ) as AVG_MONTH_TO_MONTH_CHARGES_CHARGED, 
        trunc(sum(stlf.stlfRent) over (partition by b.property_key,b.resident_key order by b.property_key)/
        round(months_between(b.end_date,b.start_date) ),2 ) as AVG_MONTHLY_SHORT_TERM_LEASE_FEES_CHARGED 
from (select distinct property_key,
        property_id,
        resident_key,
        resident_id,
        min(sd) over (partition by charge_amount,property_key,resident_key order by sd) as start_date,
        max(ed) over (partition by charge_amount,property_key,resident_key order by ed ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) as end_date,
        charge_amount
        from (
        select resident_key,
                resident_id,
                property_key,
                property_id,
                to_date(charge_post_month) as sd,
                last_day(charge_post_month) as ed,
                charge_amount,
                case
                    when lag(charge_amount) over (partition by resident_key,property_key order by charge_post_month) = charge_amount 
                         and lag(charge_amount,2) over (partition by resident_key,property_key order by charge_post_month) = charge_amount 
                        then 1
                    when lead(charge_amount) over (partition by resident_key,property_key order by charge_post_month) = charge_amount 
                         and lag(charge_amount) over (partition by resident_key,property_key order by charge_post_month) = charge_amount 
                        then 1
                    when lead(charge_amount) over (partition by resident_key,property_key order by charge_post_month) = charge_amount 
                         and lead(charge_amount,2) over (partition by resident_key,property_key order by charge_post_month) = charge_amount 
                        then 1
                end as flag
        from VW_RESIDENT_CHARGE
        where rtrim(charge_name) in ('Base Rent','HAP Rent - HAP Contribution', 'HAP Rent - Tenant Contribution')
            and charge_ref is not null
            --and property_key = '-5440550168591366425'
        order by charge_post_month
        )
where flag = 1) b
left join  
(select property_key,
        resident_key,
        charge_post_month as dt,
        charge_amount as Amenity_charges
from VW_RESIDENT_CHARGE
where rtrim(charge_name) in ('Amenities')
    and charge_ref is not null
   -- and property_key = '-5440550168591366425'
	) b1
on b1.property_key = b.property_key 
    and b1.resident_key = b.resident_key 
    and b1.dt between b.start_date and b.end_date
left join
(select property_key,
        resident_key,
        charge_post_month as dt,
        charge_amount as conc
from VW_RESIDENT_CHARGE
where rtrim(charge_name) in ('Concession','ONETIME Concession with 12 Month','ONETIME Concession with 15 Month','ONETIME Concession with 24 Month','ONETIME Concession with 36 Month')
    and charge_ref is not null
   -- and property_key = '-5440550168591366425'
	) c
on b.property_key = c.property_key 
    and b.resident_key = c.resident_key 
    and c.dt between b.start_date and b.end_date
left join 
(select property_key,
        resident_key,
        charge_post_month as dat,
        charge_amount as pet_rent
from VW_RESIDENT_CHARGE
where rtrim(charge_name) in ('Pet Fee','Pet Rent')
    and charge_ref is not null
    --and property_key = '-5440550168591366425'
	) pr
on b.property_key = pr.property_key 
    and b.resident_key = pr.resident_key 
    and pr.dat between b.start_date and b.end_date
left join 
(select property_key,
        resident_key,
        charge_post_month as daat,
        charge_amount as mtm_rent
from VW_RESIDENT_CHARGE
where rtrim(charge_name) = 'Month-To-Month Rent'
    and charge_ref is not null
    --and property_key = '-5440550168591366425'
	) mtm
on b.property_key = mtm.property_key 
    and b.resident_key = mtm.resident_key 
    and mtm.daat between b.start_date and b.end_date
left join
(select property_key,
        resident_key,
        charge_post_month as dt1,
        charge_amount as stlfRent
from VW_RESIDENT_CHARGE
where rtrim(charge_name) = 'Short Term Lease Fee'
    and charge_ref is not null
    --and property_key = '-5440550168591366425'
	) stlf
on (b.property_key = mtm.property_key 
    and b.resident_key = mtm.resident_key 
    and stlf.dt1 between b.start_date and b.end_date)
left outer join VW_LEASE lease
on b.property_key = lease.property_key
    and b.resident_key = lease.resident_key
    and b.start_date between lease.lease_start_date and lease.lease_end_date
    and lease.LEASE_STATUS not in ('Denied')
left outer join RAW_YARDI.PROPERTY prop
on b.property_id = prop.HMY 
WHERE prop.SCODE LIKE 'h%'
);

/*ROLLBACK*/
DROP VIEW IF EXISTS DATAHUB_ETL.VW_LEASE_SEGMENT;