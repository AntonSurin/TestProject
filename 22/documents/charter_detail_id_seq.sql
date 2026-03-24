create sequence documents.charter_detail_id_seq;

alter sequence documents.charter_detail_id_seq owner to postgres;

alter sequence documents.charter_detail_id_seq owned by documents.charter_detail.id;

