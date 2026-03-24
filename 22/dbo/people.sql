create table dbo.people
(
    account_name    varchar(9),
    fio             varchar(1000),
    people_type     integer,
    is_show         integer,
    doc_type        integer,
    name_doc        varchar(1000),
    serial          varchar(100),
    number          varchar(100),
    date_doc        date,
    is_by           varchar(1000),
    date_birth      date,
    date_begin_reg  date,
    date_end_reg    date,
    sex             varchar(20),
    rs              varchar(20),
    code_prop       integer,
    t_prop          varchar(100),
    dol             varchar(100),
    prm             varchar(100),
    bron            varchar(40),
    army            varchar(40),
    predadr         varchar(40),
    account_id      integer,
    person_id       integer,
    new_person_id   integer,
    new_sur_name    text,
    new_name        text,
    new_middle_name text,
    document_id     integer
);

alter table dbo.people
    owner to postgres;

