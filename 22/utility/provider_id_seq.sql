create sequence utility.provider_id_seq;

alter sequence utility.provider_id_seq owner to postgres;

alter sequence utility.provider_id_seq owned by utility.provider.id;

