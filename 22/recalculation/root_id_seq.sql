create sequence recalculation.root_id_seq;

alter sequence recalculation.root_id_seq owner to postgres;

alter sequence recalculation.root_id_seq owned by recalculation.root.id;

