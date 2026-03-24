create function convert(type integer, field integer) returns integer
    language sql
as
$$select cast(field as integer);$$;

alter function convert(integer, integer) owner to postgres;

create function convert(type numeric, field numeric) returns numeric
    language sql
as
$$select cast(field as numeric(30,10));$$;

alter function convert(numeric, numeric) owner to postgres;

create function convert(type character varying, field integer) returns text
    language sql
as
$$select cast(field as text);$$;

alter function convert(varchar, integer) owner to postgres;

