create sequence domyland.flat_id_seq;

alter sequence domyland.flat_id_seq owner to postgres;

alter sequence domyland.flat_id_seq owned by domyland.flat.id;

