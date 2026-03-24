create table domyland.pdf_status
(
    id         integer default nextval('domyland.pdf_status_id_seq'::regclass) not null
        constraint pk_pdf_status
            primary key,
    account_id integer                                                         not null,
    period_id  integer                                                         not null,
    file_name  varchar(255)                                                    not null,
    is_kp      boolean                                                         not null,
    status     boolean                                                         not null
);

alter table domyland.pdf_status
    owner to postgres;

create unique index pdf_status_ix_domyland_pdf_status_account_id_period_id
    on domyland.pdf_status (account_id, period_id);

