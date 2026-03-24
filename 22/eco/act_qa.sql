create table eco.act_qa
(
    id             integer default nextval('eco.act_qa_id_seq'::regclass) not null
        constraint pk_act_qa
            primary key,
    guid           uuid,
    type_act_str   varchar(1)                                             not null,
    number         varchar(255)                                           not null,
    date           timestamp(3)                                           not null,
    start_period   timestamp(3),
    end_period     timestamp(3),
    path_file      text,
    file_upload_id varchar(50),
    file_hash      varchar(64),
    house_id       integer
);

alter table eco.act_qa
    owner to postgres;

