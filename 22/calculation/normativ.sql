create table calculation.normativ
(
    house_id       integer not null,
    flat_id        integer not null,
    account_id     integer not null
        constraint pk_normativ
            primary key,
    n_k            numeric(9, 5),
    n_vm_kom       numeric(9, 5),
    n_gv_oi        numeric(9, 5),
    n_kgv          numeric(9, 5),
    n_gvs_gaz      numeric(9, 5),
    n_ed           numeric(9, 5),
    n_gz           numeric(9, 5),
    n_ot           numeric(9, 5),
    n_gv           numeric(9, 5),
    n_zam_gaz_klap numeric(9, 5),
    n_nxv          numeric(9, 5),
    n_knl_oi       numeric(9, 5),
    n_xv           numeric(9, 5),
    n_eodn         numeric(9, 5),
    n_xv_oi        numeric(9, 5),
    n_el_oi        numeric(9, 5),
    n_el_lgot      numeric(9, 5),
    r_k            numeric(5, 2),
    r_vm_kom       numeric(5, 2),
    r_gv_oi        numeric(5, 2),
    r_kgv          numeric(5, 2),
    r_gvs_gaz      numeric(5, 2),
    r_ed           numeric(5, 2),
    r_gz           numeric(5, 2),
    r_ot           numeric(5, 2),
    r_gv           numeric(5, 2),
    r_zam_gaz_klap numeric(5, 2),
    r_nxv          numeric(5, 2),
    r_knl_oi       numeric(5, 2),
    r_xv           numeric(5, 2),
    r_eodn         numeric(5, 2),
    r_xv_oi        numeric(5, 2),
    r_el_oi        numeric(5, 2),
    r_el_lgot      numeric(5, 2),
    n_gv_oi_xv     numeric(9, 5),
    r_gv_oi_xv     numeric(5, 2),
    n_gv_oi_nxv    numeric(9, 5),
    r_gv_oi_nxv    numeric(5, 2)
);

alter table calculation.normativ
    owner to postgres;

