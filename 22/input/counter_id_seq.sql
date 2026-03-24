create sequence input.counter_id_seq;

alter sequence input.counter_id_seq owner to postgres;

alter sequence input.counter_id_seq owned by input.counter.id;

