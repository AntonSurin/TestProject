create table "1c".snapshot_history
(
    id             integer default nextval('"1c".snapshot_history_id_seq'::regclass) not null
        constraint pk__snapshot__3214ec2720bb5766
            primary key,
    create_date    timestamp(3)                                                      not null,
    period_id      integer,
    procedure_name varchar(20),
    snapshot_name  varchar(50)
);

alter table "1c".snapshot_history
    owner to postgres;

