create table report.voting
(
    id                  integer default nextval('report.voting_id_seq'::regclass) not null
        constraint pk_voting
            primary key,
    name                varchar(50)                                               not null,
    date_first          timestamp(6),
    date_end            timestamp(6),
    forma               varchar(15)                                               not null,
    show_doc            boolean                                                   not null,
    show_phone_and_mail boolean default true                                      not null
);

alter table report.voting
    owner to postgres;

