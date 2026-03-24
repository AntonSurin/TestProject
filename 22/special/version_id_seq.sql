create sequence special.version_id_seq;

alter sequence special.version_id_seq owner to postgres;

alter sequence special.version_id_seq owned by special.version.id;

