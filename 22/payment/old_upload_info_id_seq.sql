create sequence payment.old_upload_info_id_seq;

alter sequence payment.old_upload_info_id_seq owner to postgres;

alter sequence payment.old_upload_info_id_seq owned by payment.old_upload_info.id;

