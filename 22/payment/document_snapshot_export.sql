create table payment.document_snapshot_export
(
    id          integer default nextval('payment.document_snapshot_export_id_seq'::regclass) not null,
    document_id integer                                                                      not null
);

alter table payment.document_snapshot_export
    owner to postgres;

