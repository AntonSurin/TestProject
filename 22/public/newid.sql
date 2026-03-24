create function newid() returns uuid
    immutable
    language sql
as
$$select gen_random_uuid()$$;

alter function newid() owner to postgres;

