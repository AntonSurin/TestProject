create table dbo.ellis_datas
(
    i_d             integer default nextval('dbo.ellis_datas_i_d_seq'::regclass) not null
        constraint pk_dbo_ellis_datas
            primary key,
    account_name    text,
    fio             text,
    people_type     integer,
    is_show         integer,
    doc_type        integer,
    name_doc        text,
    serial          text,
    number          text,
    date_doc        date,
    is_by           text,
    date_birth      date,
    date_begin_reg  date,
    date_end_reg    date,
    sex             text,
    rs              text,
    code_prop       integer,
    t_prop          text,
    dol             text,
    prm             text,
    bron            text,
    army            text,
    pred_adr        text,
    account_id      integer                                                      not null,
    person_id       integer                                                      not null,
    new_person_id   integer,
    new_surname     text,
    new_name        text,
    new_middle_name text,
    document_id     integer
);

alter table dbo.ellis_datas
    owner to postgres;

