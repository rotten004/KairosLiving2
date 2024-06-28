/*CHANGE*/
alter table IF EXISTS raw_rentcheck_etl.residents_ui
drop column  DATA_EXPORT_DTM,CURRENT_IND;
/*ROLLBACK*/