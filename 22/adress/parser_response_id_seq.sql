create sequence adress.parser_response_id_seq;

alter sequence adress.parser_response_id_seq owner to postgres;

alter sequence adress.parser_response_id_seq owned by adress.parser_response.id;

