create table sms.template
(
    id             integer default nextval('sms.template_id_seq'::regclass) not null
        constraint pk_template
            primary key,
    name           varchar(50)                                              not null,
    message        varchar(340)                                             not null,
    feedback_phone varchar(11),
    is_call        boolean default false                                    not null
);

alter table sms.template
    owner to postgres;

