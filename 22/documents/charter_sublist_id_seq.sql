create sequence documents.charter_sublist_id_seq;

alter sequence documents.charter_sublist_id_seq owner to postgres;

alter sequence documents.charter_sublist_id_seq owned by documents.charter_sublist.id;

