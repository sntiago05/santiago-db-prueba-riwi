create table riwi_cities
(
    id   serial primary key,
    name varchar(100) not null
);
create table riwi_technicians
(
    id   serial primary key,
    name varchar(100) not null
);

create table riwi_categories
(
    id   serial primary key,
    name varchar(100) not null
);
create table riwi_clients
(
    id      serial primary key,
    name    varchar(100) not null,
    id_city int          not null check ( id_city > 0 ),
    foreign key (id_city) references riwi_cities (id)
);

create table riwi_branches
(
    id      serial primary key,
    name    varchar(100) not null,
    id_city int          not null check ( id_city > 0 ),
    foreign key (id_city) references riwi_cities (id)
);
create table riwi_equipements
(
    id          serial primary key,
    name        varchar(100),
    category_id int check ( category_id > 0 ),
    foreign key (category_id) references riwi_categories (id)
);
create type service_type as ENUM ('Preventive Maintenance','Corrective Maintenance','Repair','Installation');
create table riwi_services
(
    id            serial primary key,
    service_date  date not null,
    hours         int  not null check ( hours > 0 ),
    cost          int  not null check (cost > 0),
    service_type  service_type,
    equipement_id int  not null check ( equipement_id > 0 ),
    id_client int not null  check ( id_client > 0),
    foreign key (equipement_id) references riwi_equipements (id),
    foreign key (id_client) references  riwi_clients(id)
);
create table riwi_work_orders
(
    id            serial primary key,
    no_rder         varchar(100) not null unique,
    branch_id     int          not null check ( branch_id > 0 ),
    technician_id int          not null check ( technician_id > 0 ),
    service_id    int          not null unique check ( service_id > 0 ),
    foreign key (branch_id) references riwi_branches (id),
    foreign key (technician_id) references riwi_technicians (id),
    foreign key (service_id) references riwi_services (id)
)