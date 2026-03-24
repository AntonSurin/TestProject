create table organization.adress
(
    id          integer default nextval('organization.adress_id_seq'::regclass) not null
        constraint pk_org_adress
            primary key,
    country     varchar(200),
    region      varchar(200),
    district    varchar(200),
    city        varchar(300),
    street      varchar(100),
    house       varchar(30),
    index       varchar(6),
    full_adress varchar generated always as ((((((
                                                     CASE
                                                         WHEN ((COALESCE(index, ''::character varying))::text = ''::text)
                                                             THEN ''::text
                                                         ELSE ((index)::text || ', '::text)
                                                         END ||
                                                     CASE
                                                         WHEN ((COALESCE(region, ''::character varying))::text = ''::text)
                                                             THEN ''::text
                                                         ELSE ((region)::text || ', '::text)
                                                         END) ||
                                                 CASE
                                                     WHEN ((COALESCE(district, ''::character varying))::text = ''::text)
                                                         THEN ''::text
                                                     ELSE ((district)::text || ', '::text)
                                                     END) ||
                                                CASE
                                                    WHEN ((COALESCE(city, ''::character varying))::text = ''::text)
                                                        THEN ''::text
                                                    ELSE ((city)::text || ', '::text)
                                                    END) ||
                                               CASE
                                                   WHEN ((COALESCE(street, ''::character varying))::text = ''::text)
                                                       THEN ''::text
                                                   ELSE ((street)::text || ', '::text)
                                                   END) || (
                                                  CASE
                                                      WHEN ((COALESCE(house, ''::character varying))::text = ''::text)
                                                          THEN ''::character varying
                                                      ELSE house
                                                      END)::text)) stored
);

alter table organization.adress
    owner to postgres;

