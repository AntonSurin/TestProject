create sequence payment.upload_info_id_seq;

alter sequence payment.upload_info_id_seq owner to postgres;

alter sequence payment.upload_info_id_seq owned by payment.upload_info.id;

