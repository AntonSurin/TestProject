create sequence parametr.recalculation_id_seq;

alter sequence parametr.recalculation_id_seq owner to postgres;

alter sequence parametr.recalculation_id_seq owned by parametr.recalculation.id;

