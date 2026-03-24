create sequence law.notifyed_id_seq;

alter sequence law.notifyed_id_seq owner to postgres;

alter sequence law.notifyed_id_seq owned by law.notifyed.id;

