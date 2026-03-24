create sequence law.attachement_id_seq;

alter sequence law.attachement_id_seq owner to postgres;

alter sequence law.attachement_id_seq owned by law.attachement.id;

