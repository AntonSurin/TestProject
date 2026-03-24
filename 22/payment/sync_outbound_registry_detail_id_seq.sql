create sequence payment.sync_outbound_registry_detail_id_seq;

alter sequence payment.sync_outbound_registry_detail_id_seq owner to postgres;

alter sequence payment.sync_outbound_registry_detail_id_seq owned by payment.sync_outbound_registry_detail.id;

