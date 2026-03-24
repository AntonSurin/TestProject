create table documents.charters_houses
(
    house_id   integer not null
        constraint fk_doc_chart_house_house_character_house_id
            references house.characteristic,
    charter_id integer not null
        constraint fk_doc_chart_houses_doc_chart_chart_id
            references documents.charter
            on delete cascade,
    constraint pk_documents_charters_houses
        primary key (house_id, charter_id)
);

alter table documents.charters_houses
    owner to postgres;

