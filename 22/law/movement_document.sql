create table law.movement_document
(
    id          integer default nextval('law.movement_document_id_seq'::regclass) not null
        constraint pk_movement_document
            primary key,
    folder_id   integer,
    notifyed_id integer                                                           not null,
    date        date                                                              not null,
    status_id   integer                                                           not null,
    doc_id      integer
        constraint fk_movement_document_doc
            references law.docs
            on delete cascade
);

alter table law.movement_document
    owner to postgres;

