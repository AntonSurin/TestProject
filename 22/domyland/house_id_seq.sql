create sequence domyland.house_id_seq;

alter sequence domyland.house_id_seq owner to postgres;

alter sequence domyland.house_id_seq owned by domyland.house.id;

