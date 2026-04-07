	 /*CHANGE*/ 
TRUNCATE ETL_MGMT.PIPELINE_SEND_EMAIL_CONFIG;
INSERT INTO  ETL_MGMT.PIPELINE_SEND_EMAIL_CONFIG (
	THIRD_PARTY
	,INTERVAL
	,EXECUTE_DAY
	,EXECUTE_TIME
	,EXUCUTE_PERIOD
	,EMAIL_SUBJECT
	,EXCEL_FILE_TEMPLATE
	,TAB_NAME
	,INDIVIDUAL_FILE_NAME
	,TXT_QUERY_FILE_NAME
	,TO_EMAIL
	,CC_EMAIL
	,EMAIL_BODY
	,ATTACHMENT_PATH
	,ACTIVE_IND
	)
VALUES  (
	'SIBI'
	,'Weekly'
	,'Wednesday'
	,'09:00'
	,'Every Wednesday at 9AM Central Time'
	,'Kairos Living Property Onboarding List For SIBI'
	,'Kairos Living Property List - SIBI'
	,'Property List'
	,'Property List'
	,'SIBI - Property List.txt'
	,'jake@sibipro.com'
	,'pcole@kairosliving.com'
	,'<html>Hello!<br><br>Please find the current property list for Kairos Living attached. Reach out if you have any questions.<br><br>Thank You!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),
        (
	'Jetty'
	,'Weekly'
	,'Wednesday'
	,'09:00'
	,'Every Wednesday at 9AM Central Time'
	,'Kairos Living Property Onboarding List For Jetty'
	,'Kairos Living Import - Jetty'
	,'Full Property List'
	,'Full Property List'
	,'Jetty - Full Property List.txt'
	,'rauddino@sayrhino.com'
	,'leasing@kairosliving.com'
	,'<html>Hello!<br><br>Please find our recent closings and our current property list for Kairos Living attached. Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),
       (
	'Jetty'
	,'Weekly'
	,'Wednesday'
	,'09:00'
	,'Every Wednesday at 9AM Central Time'
	,'Kairos Living Property Onboarding List For Jetty'
	,'Kairos Living Import - Jetty'
	,'Current Import'
	,'Current Import'
	,'Jetty - Current Import.txt'
	,'rauddino@sayrhino.com'
	,'leasing@kairosliving.com'
	,'<html>Hello!<br><br>Please find our recent closings and our current property list for Kairos Living attached. Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),
	(
    'Jetty'
    ,'Weekly'
    ,'Wednesday'
    ,'09:00'
    ,'Every Wednesday at 9AM Central Time'
    ,'Kairos Living Property Onboarding List For Jetty'
    ,'Kairos Living Import - Jetty'
    ,'Full Property List - Billing'
    ,'Full Property List - Billing'
    ,'Jetty - Billing - Full Property List.txt'
    ,'rauddino@sayrhino.com'
    ,'leasing@kairosliving.com'
    ,'<html>Hello!<br><br>Please find our recent closings and our current property list for Kairos Living attached. Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
    ,'/exportdata/','1'
	),
	(
    'Jetty'
    ,'Weekly'
    ,'Wednesday'
    ,'09:00'
    ,'Every Wednesday at 9AM Central Time'
    ,'Kairos Living Property Onboarding List For Jetty'
    ,'Kairos Living Import - Jetty'
    ,'Current Import - Billing'
    ,'Current Import - Billing'
    ,'Jetty - Billing - Current Import.txt'
    ,'rauddino@sayrhino.com'
    ,'leasing@kairosliving.com'
    ,'<html>Hello!<br><br>Please find our recent closings and our current property list for Kairos Living attached. Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
    ,'/exportdata/','1'
	),
(
	'Jetty Notice of Claims'
	,'Weekly'
	,'Wednesday'
	,'09:00'
	,'Every Wednesday at 9AM Central Time'
	,'Kairos Living Upcoming Move Outs For Jetty Claims'
	,'Kairos Living - Notice of Jetty Claims'
	,'Sheet 1'
	,'Upcoming Move Outs'
	,'Jetty Notice of Claims.txt'
	, NULL
	, NULL
	,'<html>Hi Jetty Team,<br><br>In an effort to prepare for any potential upcoming claims, find attached our list of residents who have recently moved out.<br>Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential inFormation and is For the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error,please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','0'
),
(
	'Ocala'
	,'Daily'
	,'Daily'
	,'08:30'
	,'Every day at 8:30 AM Central TIME'
	,'Vacant Property Listing for Kairos Living'
	,'FL Realtor Referral – Ocala'
	,'Listed Properties'
	,'Listed Properties'
	,'FL Realtor Referral – Ocala-Listed Properties.txt'
	,'elizabeth@lanternrealestategroup.com'
	,'wyerxa@kairosliving.com'
	,'<html>Hi there,<br><br>Please see attached our current vacant and listed properties in your area.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	)
,
(
	'Ocala'
	,'Daily'
	,'Daily'
	,'08:30'
	,'Every day at 8:30 AM Central TIME'
	,'Vacant Property Listing for Kairos Living'
	,'FL Realtor Referral – Ocala'
	,'Open Applicants'
	,'Open Applicants'
	,'FL Realtor Referral – Ocala-Open Applicants.txt'
	,'elizabeth@lanternrealestategroup.com'
	,'wyerxa@kairosliving.com'
	,'<html>Hi there,<br><br>Please see attached our current vacant and listed properties in your area.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
),
(
	'Home Depot Rapid Pass'
	,'Daily'
	,'Daily'
	,'08:30'
	,'Every day at 8:30AM Central Time'
	,'Kairos Living Property Onboarding List For Rapid Pass'
	,'Rapid Pass Property Upload'
	,'Property List'
	,'Property List'
	,'Home Depot Rapid Property Pass.txt'
	,'RPUpload@homedepot.com'
	,'pcole@kairosliving.com'
	,'<html>Hello!<br><br>Please find the current property list For Kairos Living attached. Reach out if you have any questions.<br><br>Thank you! <br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential inFormation and is For the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),
        (
	'Association Online'
	,'Weekly'
	,'Wednesday'
	,'09:00'
	,'Every Wednesday at 9AM Central Time'
	,'Kairos Living Property Onboarding List For Association Online'
	,'Vendor Imports - Weekly - Association Online'
	,'Current Import'
	,'Current Import'
	,'Association Online - Current Import.txt'
	,'hoaservice@associationonline.com;tfoechterle@associationonline.com;sjolley@associationonline.com;svandel@associationonline.com;mbeach@associationonline.com;svandel@associationline.com'
	,'closings@kairosliving.com;jcoopmans@kairosliving.com;botten@kairosliving.com'
	,'<html>Hello!<br><br>Please find our recent closings and our current property list For Kairos Living attached. Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential inFormation and is For the sole use of the intended recipient(s).Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),
        (
	'Association Online'
	,'Weekly'
	,'Wednesday'
	,'09:00'
	,'Every Wednesday at 9AM Central Time'
	,'Kairos Living Property Onboarding List For Association Online'
	,'Vendor Imports - Weekly - Association Online'
	,'Full List of Properties'
	,'Full List of Properties'
	,'Association Online - Full List of Properties.txt'
	,'hoaservice@associationonline.com;tfoechterle@associationonline.com;sjolley@associationonline.com;svandel@associationonline.com;mbeach@associationonline.com;svandel@associationline.com'
	,'closings@kairosliving.com;jcoopmans@kairosliving.com;botten@kairosliving.com'
	,'<html>Hello!<br><br>Please find our recent closings and our current property list For Kairos Living attached. Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential inFormation and is For the sole use of the intended recipient(s).Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),
        (
	'Cold River'
	,'Weekly'
	,'Wednesday'
	,'09:00'
	,'Every Wednesday at 9AM Central Time'
	,'Kairos Living Property Onboarding List For Cold River'
	,'Vendor Imports - Weekly - Cold River'
	,'Current Import'
	,'Current Import'
	,'Cold River - Current Import.txt'
	,'jcleveland@coldrivertax.com;ccapers@coldrivertax.com'
	,'closings@kairosliving.com;ap@kairosliving.com;athompson@kairosliving.com;botten@kairosliving.com'
	,'<html>Hello!<br><br>Please find our recent closings and our current property list for Kairos Living attached. Please allow up to 7 days for purchase price to be booked. Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),
        (
	'Cold River'
	,'Weekly'
	,'Wednesday'
	,'09:00'
	,'Every Wednesday at 9AM Central Time'
	,'Kairos Living Property Onboarding List For Cold River'
	,'Vendor Imports - Weekly - Cold River'
	,'Full List of Properties'
	,'Full List of Properties'
	,'Cold River - Full List of Properties.txt'
	,'jcleveland@coldrivertax.com;ccapers@coldrivertax.com'
	,'closings@kairosliving.com;ap@kairosliving.com;athompson@kairosliving.com;botten@kairosliving.com'
	,'<html>Hello!<br><br>Please find our recent closings and our current property list for Kairos Living attached. Please allow up to 7 days for purchase price to be booked. Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),(
	'Hunter Warfield'
	,'Monthly'
	,'3'
	,'09:00'
	,'Every 3rd of the Month at 9AM Central Time'
	,'Kairos Living Property Onboarding List For Hunter Warfield'
	,'Kairos Living Property List - Hunter Warfield'
	,'Sheet 1'
	,'Property List'
	,'Hunter Warfield - Sheet 1.txt'
	,'pcheffer@hunterwarfield.com'
	,'evictions@kairosliving.com;scooper@kairosliving.com;botten@kairosliving.com'
	,'<html>Hello!<br><br>Please find the current property list for Kairos Living attached. Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),(
	'Rhino'
	,'Weekly'
	,'Wednesday'
	,'09:00'
	,'Every Wednesday at 9AM Central Time'
	,'Kairos Living Property Onboarding List For Rhino'
	,'Kairos Living Import - Rhino'
	,'Newly Added Properties'
	,'Newly Added Properties'
	,'Rhino - Newly Added Properties.txt'
	,'rauddino@sayrhino.com'
	,'leasing@kairosliving.com'
	,'<html>Hello!<br><br>Please find our recent closings and our current property list for Kairos Living attached. Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),(
	'Rhino'
	,'Weekly'
	,'Wednesday'
	,'09:00'
	,'Every Wednesday at 9AM Central Time'
	,'Kairos Living Property Onboarding List For Rhino'
	,'Kairos Living Import - Rhino'
	,'Full Property List'
	,'Full Property List'
	,'Rhino - Full Property List.txt'
	,'rauddino@sayrhino.com'
	,'leasing@kairosliving.com'
	,'<html>Hello!<br><br>Please find our recent closings and our current property list for Kairos Living attached. Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','0'
	),(
	'LeaseTrack'
	,'Monthly'
	,'3'
	,'09:00'
	,'Every 3rd of the Month at 9AM Central Time'
	,'Kairos Living Property List For LeaseTrack'
	,'LeaseTrack - Kairos Living Exempt Units Report'
	,'Exempt Units'
	,'Exempt Units'
	,'Lease Track - Kairos Living Exempt Units Report - Exempt Units.txt'
	,'holly.miller@leasetrack.ai;j.cahill@leasetrack.ai'
	,'m.harding@leasetrack.ai;leasing@kairosliving.com;vyates@kairosliving.com;botten@kairosliving.com'
	,'<html>Hi Matthew,<br><br>Please see attached our full property exemption list. On the No Longer Exempt tab, you will find our homes from the past 90 days that are no longer exempt. Please let us know if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),
        (
	'LeaseTrack'
	,'Monthly'
	,'3'
	,'09:00'
	,'Every 3rd of the Month at 9AM Central Time'
	,'Kairos Living Property List For LeaseTrack'
	,'LeaseTrack - Kairos Living Exempt Units Report'
	,'No Longer Exempt Units'
	,'No Longer Exempt Units'
	,'Lease Track - Kairos Living Exempt Units Report - No Longer Exempt Units.txt'
	,'holly.miller@leasetrack.ai;j.cahill@leasetrack.ai'
	,'m.harding@leasetrack.ai;leasing@kairosliving.com;vyates@kairosliving.com;botten@kairosliving.com'
	,'<html>Hi Matthew,<br><br>Please see attached our full property exemption list. On the No Longer Exempt tab, you will find our homes from the past 90 days that are no longer exempt. Please let us know if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),
        (
	'ClickNotices'
	,'Weekly'
	,'Wednesday'
	,'09:00'
	,'Every Wednesday at 9 AM Central TIME'
	,'Kairos Living Property Onboarding List For ClickNotices'
	,'Vendor Imports - Monthly - ClickNotices'
	,'Property List'
	,'Property List'
	,'ClickNotices - Property List.txt'
	,'zzzzzzzlbell@residentinterface.com;zzzzzzzcxjcardona@possessionpartner.com'
	,'zzxxcczzzzzevictions@kairosliving.com;zzzzzzzxxzscooper@kairosliving.com;zzzzzzzcdzbotten@kairosliving.com'
	,'<html>Hello!<br><br>Please find the current property list for Kairos Living attached. Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),
        (
	'HouseLens'
	,'Daily'
	,'Daily'
	,'08:30'
	,'Every day at 8:30 AM Central TIME'
	,'Kairos Living Property List For HouseLens'
	,'Kairos Living - House Lens Report'
	,'MOVE - OUT Service'
	,'MOVE - OUT Service'
	,'House Lens - MOVE - OUT Services.txt'
	,'kairosliving@seek-now.com'
	,'pcole@kairosliving.com;vyates@kairosliving.com;jsaxon@kairosliving.com'
	,'<html>Hello!<br><br>Please find the current pipeline reports for Kairos Living attached. Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),
        (
	'HouseLens'
	,'Daily'
	,'Daily'
	,'08:30'
	,'Every day at 8:30 AM Central TIME'
	,'Kairos Living Property List For HouseLens'
	,'Kairos Living - House Lens Report'
	,'Marketing Services'
	,'Marketing Services'
	,'House Lens - Marketing Services.txt'
	,'kairosliving@seek-now.com'
	,'pcole@kairosliving.com;vyates@kairosliving.com;jsaxon@kairosliving.com'
	,'<html>Hello!<br><br>Please find the current pipeline reports for Kairos Living attached. Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),
        (
	'HouseLens'
	,'Daily'
	,'Daily'
	,'08:30'
	,'Every day at 8:30 AM Central TIME'
	,'Kairos Living Property List For HouseLens'
	,'Kairos Living - House Lens Report'
	,'Upcoming Closings'
	,'Upcoming Closings'
	,'House Lens - Upcoming Closings.txt'
	,'kairosliving@seek-now.com'
	,'pcole@kairosliving.com;vyates@kairosliving.com;jsaxon@kairosliving.com'
	,'<html>Hello!<br><br>Please find the current pipeline reports for Kairos Living attached. Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),
        (
	'Flex'
	,'Weekly'
	,'Wednesday'
	,'09:00'
	,'Every Wednesday at 9 AM Central TIME'
	,'Kairos Living Property Onboarding List For Flex'
	,'Kairos Living - Flex - Property Setup Sheet'
	,'YARDI PROPERTY LIST_SFR'
	,'Property List'
	,'Flex Property Set Up - YARDI PROPERTY LIST_SFR.txt'
	,'chantee@getflex.com'
	,'propertymgr@kairosliving.com;scooper@kairosliving.com;bhobbs@kairosliving.com;jsaxon@kairosliving.com;botten@kairosliving.com'
	,'<html>Hello!<br><br>Please find the recent closings for Kairos Living attached. Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),
        (
	'Wolf Law Firm'
	,'Monthly'
	,'3'
	,'09:00'
	,'Every 3 rd OF the Month at 9 AM Central TIME'
	,'Kairos Living Property Onboarding List For Wolf Law Firm'
	,'Vendor Imports - Monthly - Wolf Law Firm'
	,'Property List'
	,'Property List'
	,'Wolf Law Firm - Property List.txt'
	,'stephanie.loh-ternate@wolffirm.com'
	,'evictions@kairosliving.com;scooper@kairosliving.com'
	,'<html>Hello!<br><br>Please find the current property list for Kairos Living attached. Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),
        (
	'Reputation.com - Internal Survey List'
	,'Weekly'
	,'Wednesday'
	,'09:00'
	,'Every Wednesday at 9 AM Central TIME'
	,'Survey Lists For Reputation.com'
	,'Resident Weekly Survey Email Addresses'
	,'Move Outs'
	,'Move Outs'
	,'Repuation.com - Move Outs.txt'
	,'leasing@kairosliving.com'
	,'vyates@kairosliving.com;jsaxon@kairosliving.com'
	,'<html>Please see attached the weekly list of residents needing a survey.</html>'
	,'/exportdata/','1'
	),
       (
	'Reputation.com - Internal Survey List'
	,'Weekly'
	,'Wednesday'
	,'09:00'
	,'Every Wednesday at 9 AM Central TIME'
	,'Survey Lists For Reputation.com'
	,'Resident Weekly Survey Email Addresses'
	,'Renewals'
	,'Renewals'
	,'Repuation.com - Renewals.txt'
	,'leasing@kairosliving.com'
	,'vyates@kairosliving.com;jsaxon@kairosliving.com'
	,'<html>Please see attached the weekly list of residents needing a survey.</html>'
	,'/exportdata/','1'
	),
        (
	'Esusu'
	,'Monthly'
	,'6'
	,'09:00'
	,'Every 6th day of month at 9AM'
	,'Kairos Living Property List For Esusu'
	,'Kairos Living Property List For Esusu'
	,'Property List'
	,'Property List'
	,'Esusu - FULL Property List.txt'
	,'essence.auto.fee.govern.achieve@addtodropbox.com;william@esusu.org'
	,'propertymgr@kairosliving.com'
	,'<html>Hello!<br><br>Please find the current property list for Kairos Living attached.Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential inFormation and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. IF you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),(
	'ResidentShield'
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,'','0'
	),(
	'ResidentShield'
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,'','0'
	),(
	'KL Macon Vacant Homes'
	,'Weekly'
	,'Monday'
	,'08:30'
	,'Every Monday at 8:30AM Central Time'
	,'Macon Vacant Properties'
	,'Macon Vacant Properties'
	,'Macon Vacant Properties'
	,'Macon Vacant Properties'
	,'Macon Vacant Homes.txt'
	,'hbeldin@kairosliving.com;jtyus@kairosliving.com;alista@kairosliving.com;pcole@kairosliving.com;bhobbs@kairosliving.com;'
	,'techsupport@kairosliving.com;jsaxon@kairosliving.com;vyates@kairosliving.com;jalexander@kairosliving.com;'
	,'<html>Our Macon-Bibb County, GA Vacant Properties are attached.</html>'
	,'/exportdata/','1'
	),(
	'FirstService Residential - Monarch-DNU'
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,'','0'
	),(
	'FirstService Residential - Boracay-DNU'
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,'','0'
	),(
	'LA Realtor Referral'
	,'Daily'
	,'Daily'
	,'08:30'
	,'Every Day at 8:30AM Central Time'
	,'Vacant Property Listing for Kairos Living'
	,'LA Realtor Referral'
	,'Listed Properties'
	,'Listed Properties'
	,'LA Realtor Referral - Listed Properties .txt'
	,'kaysamuelrealtor@gmail.com'
	,'wyerxa@kairosliving.com'
	,'<html>HI there,<br /><br />Please see attached our current vacant and listed properties in your area.<br /><br />Thank you!<br />Kairos Living<br /><br />CONFIDENTIALITY WARNING: This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),(
	'LA Realtor Referral'
	,'Daily'
	,'Daily'
	,'08:30'
	,'Every Day at 8:30AM Central Time'
	,'Vacant Property Listing for Kairos Living'
	,'LA Realtor Referral'
	,'Open Applicants'
	,'Open Applicants'
	,'LA Realtor Referral - Open Applicants.txt'
	,'kaysamuelrealtor@gmail.com'
	,'wyerxa@kairosliving.com'
	,'<html>HI there,<br /><br />Please see attached our current vacant and listed properties in your area.<br /><br />Thank you!<br />Kairos Living<br /><br />CONFIDENTIALITY WARNING: This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),(
	'GA Realtor Referral A'
	,'Daily'
	,'Daily'
	,'08:30'
	,'Every Day at 8:30AM Central Time'
	,'Vacant Property Listing for Kairos Living'
	,'GA Realtor Referral A'
	,'Listed Properties'
	,'Listed Properties'
	,'GA Realtor Referral A - Listed Properties.txt'
	,'kmiles@lanternrealestategroup.com;laina@extolrealtygroup.com;alockman@lanternrealestategroup.com'
	,'wyerxa@kairosliving.com'
	,'<html>HI there,<br /><br />Please see attached our current vacant and listed properties in your area.<br /><br />Thank you!<br />Kairos Living<br /><br />CONFIDENTIALITY WARNING: This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),(
	'GA Realtor Referral A'
	,'Daily'
	,'Daily'
	,'08:30'
	,'Every Day at 8:30AM Central Time'
	,'Vacant Property Listing for Kairos Living'
	,'GA Realtor Referral A'
	,'Open Applicants'
	,'Open Applicants'
	,'GA Realtor Referral A - Open Applicants.txt'
	,'kmiles@lanternrealestategroup.com;laina@extolrealtygroup.com;alockman@lanternrealestategroup.com'
	,'wyerxa@kairosliving.com'
	,'<html>HI there,<br /><br />Please see attached our current vacant and listed properties in your area.<br /><br />Thank you!<br />Kairos Living<br /><br />CONFIDENTIALITY WARNING: This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),(
	'GA Realtor Referral B - DNU'
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,'','0'
	),(
	'GA Realtor Referral B - DNU'
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,''
	,'','0'
	),(
	'FL Realtor Referral'
	,'Daily'
	,'Daily'
	,'08:30'
	,'Every Day at 8:30AM Central Time'
	,'Vacant Property Listing for Kairos Living'
	,'FL Realtor Referral'
	,'Listed Properties'
	,'Listed Properties'
	,'FL Realtor Referral - Listed Properties.txt'
	,'sarahaskewmesserrealtor@gmail.com'
	,'wyerxa@kairosliving.com'
	,'<html>HI there,<br /><br />Please see attached our current vacant and listed properties in your area.<br /><br />Thank you!<br />Kairos Living<br /><br />CONFIDENTIALITY WARNING: This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),(
	'FL Realtor Referral'
	,'Daily'
	,'Daily'
	,'08:30'
	,'Every Day at 8:30AM Central Time'
	,'Vacant Property Listing for Kairos Living'
	,'FL Realtor Referral'
	,'Open Applicants'
	,'Open Applicants'
	,'FL Realtor Referral - Open Applicants.txt'
	,'sarahaskewmesserrealtor@gmail.com'
	,'wyerxa@kairosliving.com'
	,'<html>HI there,<br /><br />Please see attached our current vacant and listed properties in your area.<br /><br />Thank you!<br />Kairos Living<br /><br />CONFIDENTIALITY WARNING: This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),(
	'SC Realtor Referral'
	,'Daily'
	,'Daily'
	,'08:30'
	,'Every Day at 8:30AM Central Time'
	,'Vacant Property Listing for Kairos Living'
	,'SC Realtor Referral'
	,'Listed Properties'
	,'Listed Properties'
	,'SC Realtor Referral - Listed Properties.txt'
	,'kmiles@lanternrealestategroup.com;'
	,'wyerxa@kairosliving.com'
	,'<html>HI there,<br /><br />Please see attached our current vacant and listed properties in your area.<br /><br />Thank you!<br />Kairos Living<br /><br />CONFIDENTIALITY WARNING: This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),(
	'SC Realtor Referral'
	,'Daily'
	,'Daily'
	,'08:30'
	,'Every Day at 8:30AM Central Time'
	,'Vacant Property Listing for Kairos Living'
	,'SC Realtor Referral'
	,'Open Applicants'
	,'Open Applicants'
	,'SC Realtor Referral - Open Applicants.txt'
	,'kmiles@lanternrealestategroup.com;'
	,'wyerxa@kairosliving.com'
	,'<html>HI there,<br /><br />Please see attached our current vacant and listed properties in your area.<br /><br />Thank you!<br />Kairos Living<br /><br />CONFIDENTIALITY WARNING: This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),(
	'Leasing Summer Challenge'
	,'Weekly'
	,'Friday'
	,'08:30'
	,'Every Friday at 8:30AM Central Time'
	,'Leasing Summer Challenge'
	,'Leasing Summer Challenge'
	,'Signed Leases'
	,'Signed Leases'
	,'Summer Challenge - Signed Leases.txt'
	,'jsaxon@kairosliving.com;vyates@kairosliving.com'
	,null
	,'<html>Hi there, Please see attached our Leasing Summer Challenge results. Thank you!</html>'
	,'/exportdata/','1'
	),(
	'Leasing Summer Challenge'
	,'Weekly'
	,'Friday'
	,'08:30'
	,'Every Friday at 8:30AM Central Time'
	,'Leasing Summer Challenge'
	,'Leasing Summer Challenge'
	,'Canceled Leases'
	,'Canceled Leases'
	,'Summer Challenge - Canceled Leases.txt'
	,'jsaxon@kairosliving.com;vyates@kairosliving.com'
	,null
	,'<html>Hi there, Please see attached our Leasing Summer Challenge results. Thank you!</html>'
	,'/exportdata/','1'
	),(
	'Zillow Property Onboard'
	,'Weekly'
	,'Monday'
	,'08:30'
	,'Every Monday at 7:30AM Central Time'
	,'Kairos Property Acquisitions'
	,'Zillow Property Onboard'
	,'Kairos Acquisitions'
	,'Kairos Acquisitions'
	,'Zillow - Property Onboarding.txt'
	,'priorityrentalshelp@zillowgroup.com'
	,'leasing@kairosliving.com;alista@kairosliving.com'
	,'<html>Hi there,<br><br>Please see attached our recent acquisitions, can you please ensure the lat/long are updated for the specified properties.<br><br>Thank you!<br>Kairos Living<br><br>CONFIDENTIALITY WARNING: This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),(
	'The Highlands Referral'
	,'Daily'
	,'Daily'
	,'08:30'
	,'Every Day at 8:30AM Central Time'
	,'Vacant Property Listing for Kairos Living'
	,'The Highlands Referral'
	,'Listed Properties'
	,'Listed Properties'
	,'The Highlands- Listed Properties.txt'
	,'alockman@lanternrealestategroup.com;'
	,'wyerxa@kairosliving.com'
	,'<html>Hi there,<br><br>Please see attached our current vacant and listed properties in your area.<br><br>Thank you!<br>Kairos Living<br><br>CONFIDENTIALITY WARNING: This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),(
	'The Highlands Referral'
	,'Daily'
	,'Daily'
	,'08:30'
	,'Every Day at 8:30AM Central Time'
	,'Vacant Property Listing for Kairos Living'
	,'The Highlands Referral'
	,'Open Applicants'
	,'Open Applicants'
	,'The Highlands - Open Applicants.txt'
	,'alockman@lanternrealestategroup.com;'
	,'wyerxa@kairosliving.com'
	,'<html>Hi there,<br><br>Please see attached our current vacant and listed properties in your area.<br><br>Thank you!<br>Kairos Living<br><br>CONFIDENTIALITY WARNING: This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),(
	'Maintenance Invoice Review'
	,'Weekly'
	,'Monday'
	,'07:30'
	,'Every Monday at 7:30AM Central Time'
	,'Here are the Maintenance and PM Invoices Needing Approval'
	,'Maintenance Invoice Review'
	,'Maintenance Invoice Review'
	,'Maintenance Invoice Review'
	,'Maintenance Invoice Review.txt'
	,'imacias@kairosliving.com;'
	,''
	,'<html>Hi there,<br><br>Please see attached the invoices pending approval.<br><br>Thank you!</html>'
	,'/exportdata/','1'
	),(
	'Maintenance Invoice Review'
	,'Weekly'
	,'Thursday'
	,'07:30'
	,'Every Thursday at 7:30AM Central Time'
	,'Here are the Maintenance and PM Invoices Needing Approval'
	,'Maintenance Invoice Review'
	,'Maintenance Invoice Review'
	,'Maintenance Invoice Review'
	,'Maintenance Invoice Review.txt'
	,'imacias@kairosliving.com;'
	,''
	,'<html>Hi there,<br><br>Please see attached the invoices pending approval.<br><br>Thank you!</html>'
	,'/exportdata/','1'
	),(
	'TheGuarantors Onboarding'
	,'Weekly'
	,'Monday'
	,'08:30'
	,'Every Monday at 8:30AM Central Time'
	,'Kairos Property Acquisitions – TheGuarantors'
	,'TheGuarantors Onboarding'
	,'TheGuarantors Onboarding'
	,'TheGuarantors Onboarding'
	,'TheGuarantors Onboarding.txt'
	,'frank.jachetta@theguarantors.com;'
	,'vyates@kairosliving.com'
	,'<html>Hi there,<br><br>Please see attached our recent acquisitions.<br><br>Let us know if you have any questions.<br><br>Thank you!</html>'
	,'/exportdata/','1'
	),(
    'New Leases Weekly Summary'
    ,'Weekly'
    ,'Monday'
    ,'08:00'
    ,'Every Monday at 8AM Central Time'
    ,'Here''s our weekly new and renewed lease summary'
    , 'Weekly Summary - Signed Leases'
    , 'Weekly Summary - Signed Leases'
    , 'Weekly Summary - Signed Leases'
    , 'Weekly Summary - Signed Leases.txt'
    ,'jcoopmans@kairosliving.com;tyates@kairosliving.com'
    ,NULL
    ,'<html>Hi There,<br><br>Please see attached our signed and renewed leases from the past week.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
    ,'/exportdata/','1'
    ),(
    'New Leases Weekly Summary'
    ,'Weekly'
    ,'Monday'
    ,'08:00'
    ,'Every Monday at 8AM Central Time'
    ,'Here''s our weekly new and renewed lease summary'
    , 'Weekly Summary - Renewed Leases'
    , 'Weekly Summary - Renewed Leases'
    , 'Weekly Summary - Renewed Leases'
    , 'Weekly Summary - Renewed Leases.txt'
    , 'jcoopmans@kairosliving.com;tyates@kairosliving.com'
    ,NULL
    ,'<html>Hi There,<br><br>Please see attached our signed and renewed leases from the past week.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
    ,'/exportdata/','1'
    ),(
    'AO Lease Compliance'
    ,'Weekly'
    ,'Monday'
    ,'08:30'
    ,'Every Monday at 8:30AM Central Time'
    ,'Kairos Living Signed Lease Compliance'
    , 'AO Lease Compliance'
    , 'AO Lease Compliance'
    , 'AO Lease Compliance'
    , 'AO Lease Compliance.txt'
    , 'mbeach@associationonline.com;tfoechterle@associationonline.com;sjolley@associationonline.com;lgadecki@associationonline.com;svandel@associationonline.com'
    ,'jcoopmans@kairosliving.com;tyates@kairosliving.com'
    ,'<html>Hi There,<br><br>Please see attached our signed and renewed leases from the past week.<br><br>Please let us know if you have any questions.<br><br>Thank you!</html>'
    ,'/exportdata/','1'
    ),(
	'Atlanta Community Services'
	,'Monthly'
	,'1'
	,'08:00'
	,'Every 1st of the month at 8AM Central Time'
	,'Kairos Living Homes For Monthly Inspection'
	,'ACS Monthly Import'
	,'ACS Monthly Import'
	,'Atlanta Community Services'
	,'Atlanta Community Services.txt'
	,'sherry@atlantacommunityservices.com;s.vernon@atlantacommunityservices.com'
	,'tyates@kairosliving.com;jcoopmans@kairosliving.com;botten@kairosliving.com'
	,'<html>Hello!<br><br>Please find the monthly inspection report for Kairos Living attached. Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>'
	,'/exportdata/','1'
	),(
    'The Highlands Community Services',
    'Weekly',
    'Monday',
    '09:00',
    'Every Monday and Friday at 9AM Central Time',
    'Kairos Living Residents List for The Highlands',
    'The Highlands Weekly Import',
    'The Highlands Weekly Import',
    'The Highlands Community Services',
    'The Highlands Community Services.txt',
    'highlandsmacontreasurer@gmail.com;highlandsmaconpresident@gmail.com',
    'tyates@kairosliving.com;jcoopmans@kairosliving.com;botten@kairosliving.com',
    '<html>Hello!<br><br>Please find attached our updated residents list to ensure accurate verification of resident status. Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>',
    '/exportdata/',
    '1'
	),(
    'The Highlands Community Services',
    'Weekly',
    'Friday',
    '09:00',
    'Every Monday and Friday at 9AM Central Time',
    'Kairos Living Residents List for The Highlands',
    'The Highlands Weekly Import',
    'The Highlands Weekly Import',
    'The Highlands Community Services',
    'The Highlands Community Services.txt',
    'highlandsmacontreasurer@gmail.com;highlandsmaconpresident@gmail.com',
    'tyates@kairosliving.com;jcoopmans@kairosliving.com;botten@kairosliving.com',
    '<html>Hello!<br><br>Please find attached our updated residents list to ensure accurate verification of resident status. Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>',
    '/exportdata/',
    '1'
	),(
    'Resident List for The Pines at Ocala',
	'Weekly',
	'Monday',
	'9:00',
	'every Monday and Thursday at 9:00AM cst',
	'Kairos Living Residents List for The Pines at Ocala',
	'The Pines at Ocala Weekly Import',
	'The Pines at Ocala Weekly Import',
	'Resident List for The Pines at Ocala',
	'Resident List for The Pines at Ocala.txt',
	'susan@sadoffandfischercpa.com',
	'tyates@kairosliving.com;jcoopmans@kairosliving.com',
    '<html>Hello!<br><br>Please find attached our updated residents list for The Pines at Ocala. Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>',
	'/exportdata/',
	'1'
	),(
	'Resident List for The Pines at Ocala',
	'Weekly',
	'Thursday',
	'9:00',
	'every Monday and Thursday at 9:00AM cst',
	'Kairos Living Residents List for The Pines at Ocala',
	'The Pines at Ocala Weekly Import',
	'The Pines at Ocala Weekly Import',
	'Resident List for The Pines at Ocala',
	'Resident List for The Pines at Ocala.txt',
	'susan@sadoffandfischercpa.com',
	'tyates@kairosliving.com;jcoopmans@kairosliving.com',
    '<html>Hello!<br><br>Please find attached our updated residents list for The Pines at Ocala. Reach out if you have any questions.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>',
	'/exportdata/',
	'1'
	),(
    'Move Out Extension Candidates',
	'Monthly',
	'25',
	'9:00',
	'Every 25th of the Month at 9AM Central Time',
	'Monthly Move Out Extension Candidates',
	'Move Out Extension Candidates',
	'Move Out Extension Candidates',
	'Move Out Extension Candidates',
	'Move Out Extension Candidates.txt',
	'ahaines@kairosliving.com;bmodesty@kairosliving.com',
	'vyates@kairosliving.com',
	'<html>Hi there,<br><br>Please see attached the list of residents who potentially qualify for a move out extension.<br><br>Thank you!</html>',
	'/exportdata/',
	'1'
	),(
    'Cent Ops Invoice Review',
	'Weekly',
	'Monday',
	'7:30',
	'Every Monday at 7:30AM Central Time',
	'Here are the Cent Ops Invoices Needing Approval',
	'Cent Ops Invoice Review',
    'Cent Ops Invoice Review',
	'Cent Ops Invoice Review',
	'Cent Ops Invoice Review.txt',
	'jcoopmans@kairosliving.com;jsaxon@kairosliving.com',
    NULL,
	'<html>Hi there,<br><br>Please see attached the invoices pending approval.<br><br>Thank you!</html>',
	'/exportdata/',
	'1'
	),(
	'Leasing Invoice Review',
	'Weekly',
	'Monday',
	'7:30',
	'Every Monday at 7:30AM Central Time',
	'Here are the Leasing Invoices Needing Approval',
	'Leasing Invoice Review',
	'Leasing Invoice Review',
	'Leasing Invoice Review',
	'Leasing Invoice Review.txt',
	'cjones@kairosliving.com;jsaxon@kairosliving.com',
	NUll,
	'<html>Hi there,<br><br>Please see attached the invoices pending approval.<br><br>Thank you!</html>',
	'/exportdata/',
	'1'
	),(
    'Orlando',
	'Daily',
	'Daily',
	'8:30',
	'Every day at 8:30AM Central Time',
    'Vacant Property Listing for Kairos Living',
	'FL Realtor Referral – Orlando',
	'Listed Properties',
	'Listed Properties',
    'FL Realtor Referral – Orlando - Listed Properties.txt',
    'elizabeth@lanternrealestategroup.com',
	'leasing@kairosliving.com;wyerxa@kairosliving.com',
    '<html>Hi there,<br><br>Please see attached our current vacant and listed properties in your area.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>',
	'/exportdata/',
	'1'
	),(
    'Orlando',
	'Daily',
	'Daily',
	'8:30',
	'Every day at 8:30AM Central Time',
    'Vacant Property Listing for Kairos Living',
	'FL Realtor Referral – Orlando',
	'Open Applicants',
	'Open Applicants',
	'FL Realtor Referral – Orlando - Open Applicants.txt',
	'elizabeth@lanternrealestategroup.com',
	'leasing@kairosliving.com;wyerxa@kairosliving.com',
	'<html>Hi there,<br><br>Please see attached our current vacant and listed properties in your area.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>',
	'/exportdata/',
	'1'
	),(
	'Rejected Invoice Spreadsheet',
	'Weekly',
	'Monday',
	'8:00',
	'Every Monday at 8AM Central Time',
	'Here is the rejection spreadsheet for review',
	'Rejected Invoice Spreadsheet',
	'Rejected Invoice Spreadsheet',
	'Rejected Invoice Spreadsheet',
	'Rejected Invoice Spreadsheet.txt',
	'imacias@kairosliving.com;kmontiegel@kairosliving.com;aphipps@kairosliving.com',
	'',
	'<html>Hello!<br>Please see attached spreadsheet for rejected invoices.<br><br>Thank you!<br>Kairos Living<br><br>CONFIDENTIALITY WARNING: This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>',
	'/exportdata/',
	'1'
	),(
    'AL Realtor Referral – Huntsville & Tuscaloosa',
	'Daily',
	'Daily',
	'8:30',
	'Every Day at 8:30AM Central Time',
	'Vacant Property Listing for Kairos Living',
	'AL Realtor Referral – Huntsville & Tuscaloosa',
	'Listed Properties',
	'Listed Properties',
	'AL Realtor Referral – Huntsville & Tuscaloosa - Listed Properties.txt',
	'jessica@youvegotaccess.com',
	'leasing@kairosliving.com;wyerxa@kairosliving.com',
	'<html>Hi there,<br><br>Please see attached our current vacant and listed properties in your area.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>',
	'/exportdata/','1'
	),(
    'AL Realtor Referral – Huntsville & Tuscaloosa',
	'Daily',
	'Daily',
	'8:30',
	'Every Day at 8:30AM Central Time',
	'Vacant Property Listing for Kairos Living',
	'AL Realtor Referral – Huntsville & Tuscaloosa',
	'Open Applicants',
	'Open Applicants',
	'AL Realtor Referral – Huntsville & Tuscaloosa - Open Applicants.txt',
	'jessica@youvegotaccess.com',
	'leasing@kairosliving.com;wyerxa@kairosliving.com',
    '<html>Hi there,<br><br>Please see attached our current vacant and listed properties in your area.<br><br>Thank you!<br>Kairos Living<br><br><b>CONFIDENTIALITY WARNING:</b> This email may contain privileged or confidential information and is for the sole use of the intended recipient(s). Any unauthorized use or disclosure of this communication is prohibited. If you believe that you have received this email in error, please notify the sender immediately and delete it from your system.</html>',
	'/exportdata/','1'
	),(
	'Kairos Living Address Changes Not Matching Yardi'
	,'Address Internal'
	,'Changed Address'
	,'NA'
	,'NA Address'
	,'Address Changes on Homes Not Matching Yardi'
	,'Address Changes on Homes Not Matching Yardi'
	,''
	,'Kairos_Technology_No_Match'
	,'KL Address Changes Not Matching Yardi.txt'
	,'techsupport@kairosliving.com'
	,'deisenstein@kairosliving.com'
	,'<HTML><br>Kairos Technology Team,<br><br>There are validated Salesforce addresses where the homes ID is not in Yardi. Please see list attached.<br><br>Thank you,<br>Kairos Living</HTML>'
	,'/exportdata/','1'
	),(
	'Kairos Living Address Changes Technology FullList'
	,'Address Internal'
	,'Changed Addresses'
	,'NA'
	,'NA Address'
	,'Notification of Address Changes'
	,'Notification of Address Changes'
	,''
	,'Kairos_Technology_Updates'
	,'Kairos Living Address Changes FullList.txt'
	,'techsupport@kairosliving.com'
	,'deisenstein@kairosliving.com'
	,'<HTML><br>Kairos Technology Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file. Changes noted as MAJOR have been broadcast out to all partners. Changes noted as MINOR are for internal reference. All address changes need to be loaded to Yardi.<br><br>Thank you,<br>Kairos Living</HTML>'
	,'/exportdata/','1'
	),(
	'Kairos Living Accounting'
	,'Address - Partners'
	,'Notification of Address Changes'
	,'NA'
	,'NA Address'
	,'Notification of Address Changes'
	,'Notification of Address Changes'
	,''
	,'Kairos_Accounting_Updates'
	,'Kairos Living Address Changes.txt'
	,'AccountingFinance@kairosliving.com'
	,''
	,'<HTML><br>Kairos Accounting Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file. Please reach out to any impacted partners / lenders so they are aware.<br><br>Thank you,<br>Kairos Living</HTML>'
	,'/exportdata/','1'
	),(
	'HomePro'
	,'Address - Partners'
	,'Notification of Address Changes'
	,'NA'
	,'NA Address'
	,'Kairos Living - Notification of Address Changes'
	,'Kairos Living - Notification of Address Changes'
	,''
	,'Kairos_HomePro_Updates'
	,'Kairos Living Address Changes.txt'
	,'anthonywilk@pwsc.com'
	,'pcole@kairosliving.com'
	,'<HTML><br>HomePro Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br><b>Reminder:</b> You are receiving this email because we recently updated property addresses to reflect USPS-recommended changes. These updates help ensure our recrds remain accurate and current. Some changes are minor (e.g. Lane to Ln), while others may be more significant (e.g. 100 Dawson St to 100 SW Dawson St).<br><br>Thank you,<br>Kairos Living</HTML>'
	,'/exportdata/','1'
	),(
	'LeaseTrack_AddressChange'
	,'Address - Partners'
	,'Notification of Address Changes'
	,'NA'
	,'NA Address'
	,'Kairos Living - Notification of Address Changes'
	,'Kairos Living - Notification of Address Changes'
	,''
	,'Kairos_LeaseTrack_Updates'
	,'Kairos Living Address Changes.txt'
	,'help@leasetrack.com;m.harding@leasetrack.ai'
	,'vyates@kairosliving.com'
	,'<HTML><br>LeaseTrack Team,Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br><b>Reminder:</b> You are receiving this email because we recently updated property addresses to reflect USPS-recommended changes. These updates help ensure our recrds remain accurate and current. Some changes are minor (e.g. Lane to Ln), while others may be more significant (e.g. 100 Dawson St to 100 SW Dawson St).<br><br>Thank you,<br>Kairos Living</HTML>'
	,'/exportdata/','1'
	),(
	'ResidentShield_AddressChange'
	,'Address - Partners'
	,'Notification of Address Changes'
	,'NA'
	,'NA Address'
	,'Kairos Living - Notification of Address Changes'
	,'Kairos Living - Notification of Address Changes'
	,''
	,'Kairos_ResidentShield_Updates'
	,'Kairos Living Address Changes.txt'
	,'jody.long@yardi.com'
	,'vyates@kairosliving.com'
	,'<HTML><br>Resident Shield Team,Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br><b>Reminder:</b> You are receiving this email because we recently updated property addresses to reflect USPS-recommended changes. These updates help ensure our recrds remain accurate and current. Some changes are minor (e.g. Lane to Ln), while others may be more significant (e.g. 100 Dawson St to 100 SW Dawson St).<br><br>Thank you,<br>Kairos Living</HTML>'
	,'/exportdata/','1'
	),(
	'Jetty_AddressChange'
	,'Address - Partners'
	,'Notification of Address Changes'
	,'NA'
	,'NA Address'
	,'Kairos Living - Notification of Address Changes'
	,'Kairos Living - Notification of Address Changes'
	,''
	,'Kairos_Jetty_Updates'
	,'Kairos Living Address Changes.txt'
	,'rauddino@sayrhino.com'
	,'vyates@kairosliving.com;alista@kairosliving.com'
	,'<HTML><br>Jetty Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br><b>Reminder:</b> You are receiving this email because we recently updated property addresses to reflect USPS-recommended changes. These updates help ensure our recrds remain accurate and current. Some changes are minor (e.g. Lane to Ln), while others may be more significant (e.g. 100 Dawson St to 100 SW Dawson St).<br><br>Thank you,<br>Kairos Living</HTML>'
	,'/exportdata/','1'
	),(
	'Rhino_AddressChange'
	,'Address - Partners'
	,'Notification of Address Changes'
	,'NA'
	,'NA Address'
	,'Kairos Living - Notification of Address Changes'
	,'Kairos Living - Notification of Address Changes'
	,''
	,'Kairos_Rhino_Updates'
	,'Kairos Living Address Changes.txt'
	,'rauddino@sayrhino.com'
	,'vyates@kairosliving.com;alista@kairosliving.com'
	,'<HTML><br>Rhino Team,Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br><b>Reminder:</b> You are receiving this email because we recently updated property addresses to reflect USPS-recommended changes. These updates help ensure our recrds remain accurate and current. Some changes are minor (e.g. Lane to Ln), while others may be more significant (e.g. 100 Dawson St to 100 SW Dawson St).<br><br>Thank you,<br>Kairos Living</HTML>'
	,'/exportdata/','1'
	),(
	'HouseLens_AddressChange'
	,'Address - Partners'
	,'Notification of Address Changes'
	,'NA'
	,'NA Address'
	,'Kairos Living - Notification of Address Changes'
	,'Kairos Living - Notification of Address Changes'
	,''
	,'Kairos_HouseLens_Updates'
	,'Kairos Living Address Changes.txt'
	,'mcrone@houselens.com;dferrer@seek-now.com'
	,'vyates@kairosliving.com;alista@kairosliving.com;wyerxa@kairosliving.com'
	,'<HTML><br>HouseLens Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br><b>Reminder:</b> You are receiving this email because we recently updated property addresses to reflect USPS-recommended changes. These updates help ensure our recrds remain accurate and current. Some changes are minor (e.g. Lane to Ln), while others may be more significant (e.g. 100 Dawson St to 100 SW Dawson St).<br><br>Thank you,<br>Kairos Living</HTML>'
	,'/exportdata/','1'
	),(
	'Leasing Team'
	,'Address - Partners'
	,'Notification of Address Changes'
	,'NA'
	,'NA Address'
	,'Notification of Address Changes'
	,'Notification of Address Changes'
	,''
	,'Kairos_Leasing_Updates'
	,'Kairos Living Address Changes.txt'
	,'leasing@kairosliving.com'
	,'vyates@kairosliving.com;alista@kairosliving.com'
	,'<HTML><br>Leasing Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file. Please work with RentCafe support to graveyard and recreated the impacted properties.<br><br>Thank you,<br>Kairos Living</HTML>'
	,'/exportdata/','1'
	),(
	'Association Online_AddressChanges'
	,'Address - Partners'
	,'Notification of Address Changes'
	,'NA'
	,'NA Address'
	,'Kairos Living - Notification of Address Changes'
	,'Kairos Living - Notification of Address Changes'
	,''
	,'Kairos_AssociationOnline_Updates'
	,'Kairos Living Address Changes.txt'
	,'kairoshoa@associationonline.com'
	,'tyates@kairosliving.com'
	,'<HTML><br>Association Online Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br><b>Reminder:</b> You are receiving this email because we recently updated property addresses to reflect USPS-recommended changes. These updates help ensure our recrds remain accurate and current. Some changes are minor (e.g. Lane to Ln), while others may be more significant (e.g. 100 Dawson St to 100 SW Dawson St).<br><br>Thank you,<br>Kairos Living</HTML>'
	,'/exportdata/','1'
	),(
	'TaskEasy'
	,'Address - Partners'
	,'Notification of Address Changes'
	,'NA'
	,'NA Address'
	,'Kairos Living - Notification of Address Changes'
	,'Kairos Living - Notification of Address Changes'
	,''
	,'Kairos_TaskEasy_Updates'
	,'Kairos Living Address Changes.txt'
	,'arynne.mehl@taskeasy.com'
	,'tyates@kairosliving.com'
	,'<HTML><br>Task Easy Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br><b>Reminder:</b> You are receiving this email because we recently updated property addresses to reflect USPS-recommended changes. These updates help ensure our recrds remain accurate and current. Some changes are minor (e.g. Lane to Ln), while others may be more significant (e.g. 100 Dawson St to 100 SW Dawson St).<br><br>Thank you,<br>Kairos Living</HTML>'
	,'/exportdata/','1'
	),(
	'Conservice'
	,'Address - Partners'
	,'Notification of Address Changes'
	,'NA'
	,'NA Address'
	,'Kairos Living - Notification of Address Changes'
	,'Kairos Living - Notification of Address Changes'
	,''
	,'Kairos_Conservice_Updates'
	,'Kairos Living Address Changes.txt'
	,'abushnell@conservice.com;dhemmert@conservice.com'
	,'tyates@kairosliving.com'
	,'<HTML><br>Conservice Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br><b>Reminder:</b> You are receiving this email because we recently updated property addresses to reflect USPS-recommended changes. These updates help ensure our recrds remain accurate and current. Some changes are minor (e.g. Lane to Ln), while others may be more significant (e.g. 100 Dawson St to 100 SW Dawson St).<br><br>Thank you,<br>Kairos Living</HTML>'
	,'/exportdata/','1'
	),(
	'ResidentInterface'
	,'Address - Partners'
	,'Notification of Address Changes'
	,'NA'
	,'NA Address'
	,'Kairos Living - Notification of Address Changes'
	,'Kairos Living - Notification of Address Changes'
	,''
	,'Kairos_ResidentInterface_Updates'
	,'Kairos Living Address Changes.txt'
	,'nam@hunterwarfield.com'
	,'scooper@kairosliving.com'
	,'<HTML><br>Resident Interface Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br><b>Reminder:</b> You are receiving this email because we recently updated property addresses to reflect USPS-recommended changes. These updates help ensure our recrds remain accurate and current. Some changes are minor (e.g. Lane to Ln), while others may be more significant (e.g. 100 Dawson St to 100 SW Dawson St).<br><br>Thank you,<br>Kairos Living</HTML>'
	,'/exportdata/','1'
	),(
	'Flex_AddressChange'
	,'Address - Partners'
	,'Notification of Address Changes'
	,'NA'
	,'NA Address'
	,'Kairos Living - Notification of Address Changes'
	,'Kairos Living - Notification of Address Changes'
	,''
	,'Kairos_Flex_Updates'
	,'Kairos Living Address Changes.txt'
	,'chantee@getflex.com;felix@getflex.com'
	,'scooper@kairosliving.com'
	,'<HTML><br>Flex Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br><b>Reminder:</b> You are receiving this email because we recently updated property addresses to reflect USPS-recommended changes. These updates help ensure our recrds remain accurate and current. Some changes are minor (e.g. Lane to Ln), while others may be more significant (e.g. 100 Dawson St to 100 SW Dawson St).<br><br>Thank you,<br>Kairos Living</HTML>'
	,'/exportdata/','1'
	),(
	'Alliant_AddressChange'
	,'Address - Partners'
	,'Notification of Address Changes'
	,'NA'
	,'NA Address'
	,'Kairos Living - Notification of Address Changes'
	,'Kairos Living - Notification of Address Changes'
	,''
	,'Kairos_Alliant_Updates'
	,'Kairos Living Address Changes.txt'
	,'jessica.bailey@alliant.com'
	,'accountingfinance@kairosliving.com'
	,'<HTML><br>Alliant Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br><b>Reminder:</b> You are receiving this email because we recently updated property addresses to reflect USPS-recommended changes. These updates help ensure our recrds remain accurate and current. Some changes are minor (e.g. Lane to Ln), while others may be more significant (e.g. 100 Dawson St to 100 SW Dawson St).<br><br>Thank you,<br>Kairos Living</HTML>'
	,'/exportdata/','1'
	),(
	'RentCheck_AddressChange'
	,'Address - Partners'
	,'Notification of Address Changes'
	,'NA'
	,'NA Address'
	,'Kairos Living - Notification of Address Changes'
	,'Kairos Living - Notification of Address Changes'
	,''
	,'Kairos_RentCheck_Updates'
	,'Kairos Living Address Changes.txt'
	,'lucy@getrentcheck.com'
	,'rchio@kairosliving.com'
	,'<HTML><br>RentCheck Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file.<br><br><b>Reminder:</b> You are receiving this email because we recently updated property addresses to reflect USPS-recommended changes. These updates help ensure our recrds remain accurate and current. Some changes are minor (e.g. Lane to Ln), while others may be more significant (e.g. 100 Dawson St to 100 SW Dawson St).<br><br>Thank you,<br>Kairos Living</HTML>'
	,'/exportdata/','1'
	),(
	'PropertyManagement'
	,'Address - Partners'
	,'Notification of Address Changes'
	,'NA'
	,'NA Address'
	,'Notification of Address Changes'
	,'Notification of Address Changes'
	,''
	,'Kairos_PM_Updates'
	,'Kairos Living Address Changes.txt'
	,'propertymgr@kairosliving.com'
	,'bhobbs@kairosliving.com'
	,'<HTML><br>Property Management Team,<br><br>Please note that there has been a change in the property address for one or more of our Homes. Details of the changes are in the attached file. For majorly impacted residents, please be sure to reach out and notify them of the change in their address.<br><br>Thank you,<br>Kairos Living</HTML>'
	,'/exportdata/','1'
	),(
	'TechSupportMismatch'
	,'YardiMismatch'
	,'YardiMismatch'
	,'NA'
	,'NA'
	,'Yardi Mismatched Verified Addresses'
	,'Yardi Mismatched Verified Addresses'
	,''
	,'Kairos_Yardi_Mismatched_Address'
	,'Yardi Mismatched Addresses.txt'
	,'techsupport@kairosliving.com'
	,'deisenstein@kairosliving.com'
	,'<HTML><br>Technology Team,<br><br>Please see attached list of homes where the address was verified, but has since been updated back to the wrong address in Yardi.<br><br>Thank you,<br>Kairos Living</HTML>'
	,'/exportdata/','1'
	);

/*ROLLBACK*/
SELECT 1;
