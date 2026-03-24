create table law.state_duty
(
    folder_id              integer       not null
        constraint pk_state_duty
            primary key
        constraint fk_state_duty_folder
            references law.folder
            on delete cascade,
    state_duty_sum         numeric(9, 2) not null,
    calculated_date        date,
    payment_date           date,
    payment_date_by_debtor date
);

alter table law.state_duty
    owner to postgres;

