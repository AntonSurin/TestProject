create sequence account.print_anotation_id_seq;

alter sequence account.print_anotation_id_seq owner to postgres;

alter sequence account.print_anotation_id_seq owned by account.print_anotation.id;

