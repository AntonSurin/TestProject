create sequence payment.document_snapshot_export_id_seq;

alter sequence payment.document_snapshot_export_id_seq owner to postgres;

alter sequence payment.document_snapshot_export_id_seq owned by payment.document_snapshot_export.id;

