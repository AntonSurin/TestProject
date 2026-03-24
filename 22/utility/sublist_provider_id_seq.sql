create sequence utility.sublist_provider_id_seq;

alter sequence utility.sublist_provider_id_seq owner to postgres;

alter sequence utility.sublist_provider_id_seq owned by utility.sublist_provider.id;

