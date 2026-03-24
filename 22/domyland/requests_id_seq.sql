create sequence domyland.requests_id_seq;

alter sequence domyland.requests_id_seq owner to postgres;

alter sequence domyland.requests_id_seq owned by domyland.requests.id;

