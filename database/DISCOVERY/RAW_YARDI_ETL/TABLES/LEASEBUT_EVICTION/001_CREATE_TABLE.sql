/*CHANGE*/
DROP TABLE IF EXISTS raw_yardi_etl.dbo_leasebut_eviction;

CREATE OR REPLACE TABLE raw_yardi_etl.leasebut_eviction
(
    HMY                                            NUMBER (18,0),
	HCODE                                          NUMBER (18,0),
	SCODE                                          VARCHAR(200),
	SNAME                                          VARCHAR(200),
	address                                        VARCHAR(500),
	resident                                       VARCHAR(500),
	attorney                                       VARCHAR(500),
	evictiontype                                   VARCHAR(200),
	agreements                                     VARCHAR(200),
	paymentdates                                   VARCHAR(200),
	dtpayment1                                     TIMESTAMP_TZ,
	dtpayment2                                     TIMESTAMP_TZ,
	dtpayment3                                     TIMESTAMP_TZ,
	dtpayment4                                     TIMESTAMP_TZ,
	dtpayment5                                     TIMESTAMP_TZ,
	dtpayment6                                     TIMESTAMP_TZ,
	notes                                          VARCHAR(2000),
	paymentamt1                                    NUMBER (21,2),
	paymentamt2                                    NUMBER (21,2),
	paymentamt3                                    NUMBER (21,2),
	paymentamt4                                    NUMBER (21,2),
	paymentamt5                                    NUMBER (21,2),
	paymentamt6                                    NUMBER (21,2),
	paymentsat1                                    VARCHAR(200),
	paymentsat2                                    VARCHAR(200),
	paymentsat3                                    VARCHAR(200),
	paymentsat4                                    VARCHAR(200),
	paymentsat5                                    VARCHAR(200),
	paymentsat6                                    VARCHAR(200),
	dtnotice                                       TIMESTAMP_TZ,
	dtreferral                                     TIMESTAMP_TZ,
	dtfiling                                       TIMESTAMP_TZ,
	dthearing                                      TIMESTAMP_TZ,
	terms                                          VARCHAR(500),
	paymentamts                                    VARCHAR(200),
	dtpossession                                   TIMESTAMP_TZ,
	dtwrit                                         TIMESTAMP_TZ,
	dtsetout                                       TIMESTAMP_TZ,
	appeal                                         VARCHAR(200),
	bankruptcy                                     VARCHAR(200),
	paymentssat                                    VARCHAR(200),
    etl_inserted_by                                VARCHAR            NOT NULL DEFAULT CURRENT_USER,
    etl_inserted_dtm                               TIMESTAMP_NTZ      NOT NULL DEFAULT CURRENT_TIMESTAMP,
     
    CONSTRAINT pk_leasebut_eviction PRIMARY KEY (hmy)
);

/*ROLLBACK*/
DROP TABLE IF EXISTS raw_yardi_etl.leasebut_eviction;