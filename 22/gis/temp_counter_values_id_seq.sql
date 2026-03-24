create sequence gis.temp_counter_values_id_seq;

alter sequence gis.temp_counter_values_id_seq owner to postgres;

alter sequence gis.temp_counter_values_id_seq owned by gis.temp_counter_values.id;

