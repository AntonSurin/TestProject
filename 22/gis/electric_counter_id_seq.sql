create sequence gis.electric_counter_id_seq;

alter sequence gis.electric_counter_id_seq owner to postgres;

alter sequence gis.electric_counter_id_seq owned by gis.electric_counter.id;

