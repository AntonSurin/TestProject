create sequence recalculation.parametr_for_change_id_seq;

alter sequence recalculation.parametr_for_change_id_seq owner to postgres;

alter sequence recalculation.parametr_for_change_id_seq owned by recalculation.parametr_for_change.id;

