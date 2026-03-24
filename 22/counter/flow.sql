create table counter.flow
(
    counter_id        integer                  not null
        constraint fk_flow_list
            references counter.list
            on update cascade,
    period_id         integer                  not null
        constraint fk_flow_list1
            references period.list
            on update cascade,
    prev_value        numeric(13, 5) default 0 not null,
    value             numeric(13, 5),
    c_value           numeric(13, 5) default 0 not null,
    flow_type_id      smallint       default 0 not null,
    sublist_id        integer                  not null,
    rate              numeric(9, 6),
    prev_date         date,
    date              date,
    session_id        integer
        constraint fk_flow_session
            references security.session,
    security_date     timestamp(3),
    gis_status_upload boolean,
    flow              numeric generated always as (
        CASE
            WHEN ((((COALESCE(value, (0)::numeric) - COALESCE(prev_value, (0)::numeric)) -
                    COALESCE(c_value, (0)::numeric)) * rate) < (0)::numeric) THEN (0)::numeric
            ELSE (((COALESCE(value, (0)::numeric) - COALESCE(prev_value, (0)::numeric)) -
                   COALESCE(c_value, (0)::numeric)) * rate)
            END) stored,
    constraint pk_flow_counter
        primary key (counter_id, period_id)
);

alter table counter.flow
    owner to postgres;

create index flow_idx_flow_type
    on counter.flow (flow_type_id) include (counter_id, period_id);

create index flow_idx_period_id_flow_type
    on counter.flow (period_id, flow_type_id) include (counter_id, prev_value, value);

create unique index flow_idx_period_sublist_counter_values
    on counter.flow (period_id, sublist_id, counter_id) include (prev_value, value, flow_type_id);

