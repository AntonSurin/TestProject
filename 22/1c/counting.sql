create table "1c".counting
(
    id            integer not null
        constraint pk_counting
            primary key,
    counting_id   integer
        constraint fk_counting_counting1
            references organization.counting,
    counting_guid uuid
);

alter table "1c".counting
    owner to postgres;

