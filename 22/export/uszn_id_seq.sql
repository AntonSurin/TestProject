create sequence export.uszn_id_seq;

alter sequence export.uszn_id_seq owner to postgres;

alter sequence export.uszn_id_seq owned by export.uszn.id;

