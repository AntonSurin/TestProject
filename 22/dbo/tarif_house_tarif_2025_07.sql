create table dbo.tarif_house_tarif_2025_07
(
    house_id    integer,
    tarif_id    integer,
    number      integer,
    date_begin  date,
    date_end    date,
    type        varchar(50),
    insert_date timestamp(3)
);

alter table dbo.tarif_house_tarif_2025_07
    owner to postgres;

