create sequence domyland.units_id_seq;

alter sequence domyland.units_id_seq owner to postgres;

alter sequence domyland.units_id_seq owned by domyland.units.id;

