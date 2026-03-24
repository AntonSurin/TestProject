create sequence domyland.counter_id_seq;

alter sequence domyland.counter_id_seq owner to postgres;

alter sequence domyland.counter_id_seq owned by domyland.counter.id;

