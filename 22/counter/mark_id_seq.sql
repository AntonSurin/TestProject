create sequence counter.mark_id_seq;

alter sequence counter.mark_id_seq owner to postgres;

alter sequence counter.mark_id_seq owned by counter.mark.id;

