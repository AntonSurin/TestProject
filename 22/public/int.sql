create function int() returns integer
    immutable
    language sql
as
$$
select 0:: integer;
$$;

alter function int() owner to postgres;

