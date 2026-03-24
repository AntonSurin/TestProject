create table gis.appeals
(
    id                                integer default nextval('gis.appeals_id_seq'::regclass) not null
        constraint pk_appeals
            primary key,
    guid                              uuid                                                    not null,
    parent_appeal_guid                uuid,
    is_org                            boolean,
    person                            varchar(310),
    email                             varchar(100),
    phone                             varchar(20),
    address                           varchar(100),
    apartment_number                  varchar(100),
    appeal_number                     varchar(30),
    appeal_date_create                timestamp(3),
    topic                             varchar(250),
    oktmo                             varchar(11),
    text                              text,
    answerer_guid                     uuid,
    attachments                       text,
    house_id                          integer,
    rolled_over                       boolean,
    answer_is_not_required            boolean,
    appeal_withdrawn                  boolean,
    withdrawn_comment                 varchar(1000),
    is_read                           boolean default false,
    status                            integer,
    execution_end_date                timestamp(3),
    execution_date                    timestamp(3),
    execution_date_proceeding_comment text,
    is_execution_date_proceeded       boolean,
    execution_date_gis                timestamp(3),
    answerer_guid_gis                 uuid,
    answer_is_not_required_gis        boolean,
    answer_is_not_required_cause      varchar(500)
);

alter table gis.appeals
    owner to postgres;

