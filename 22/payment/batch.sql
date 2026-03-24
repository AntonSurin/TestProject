create table payment.batch
(
    id          integer       default nextval('payment.batch_id_seq'::regclass) not null
        constraint pk_payment_batch
            primary key,
    period_id   integer                                                         not null
        constraint fk_batch_list
            references period.list
            on update cascade,
    counting_id integer                                                         not null
        constraint fk_batch_counting
            references organization.counting,
    date        date                                                            not null,
    number      integer                                                         not null,
    sum         numeric(9, 2) default 0                                         not null,
    bank_id     integer                                                         not null
        constraint fk_batch_book
            references parametr.book,
    created_at  timestamp(6),
    session_id  integer,
    description varchar(100),
    origin      smallint      default 0                                         not null
);

alter table payment.batch
    owner to postgres;

create index batch_idx_period_id
    on payment.batch (period_id) include (date, number);

