create table counter.pulsar
(
    counter_id integer not null
        constraint fk__pulsar__counter_i__2846984b
            references counter.list,
    pulsar_id  integer
);

alter table counter.pulsar
    owner to postgres;

create unique index pulsar_uq__pulsar__f12879c56c12751d
    on counter.pulsar (counter_id);

