create sequence counter.group_id_seq;

alter sequence counter.group_id_seq owner to postgres;

alter sequence counter.group_id_seq owned by counter."group".id;

