create sequence domyland.messages_id_seq;

alter sequence domyland.messages_id_seq owner to postgres;

alter sequence domyland.messages_id_seq owned by domyland.messages.id;

