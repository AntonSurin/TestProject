create table dbo.old_tarif
(
    id         integer default nextval('dbo.old_tarif_id_seq'::regclass) not null,
    house_id   integer                                                   not null,
    tarif_id   integer                                                   not null,
    number     smallint                                                  not null,
    date_begin date                                                      not null,
    date_end   date
);

alter table dbo.old_tarif
    owner to postgres;

