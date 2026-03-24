create sequence adress.message_id_seq;

alter sequence adress.message_id_seq owner to postgres;

alter sequence adress.message_id_seq owned by adress.message.id;

