create sequence domyland.customers_id_seq;

alter sequence domyland.customers_id_seq owner to postgres;

alter sequence domyland.customers_id_seq owned by domyland.customers.id;

