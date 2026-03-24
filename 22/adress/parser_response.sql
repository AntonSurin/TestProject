create table adress.parser_response
(
    id       integer default nextval('adress.parser_response_id_seq'::regclass) not null,
    flat_id  integer                                                            not null
        constraint adress_parser_response_to_adress_flat
            references adress.flat
            on delete cascade,
    response text
);

alter table adress.parser_response
    owner to postgres;

create index parser_response_idx_adress_parser_response_flat_id
    on adress.parser_response (flat_id);

