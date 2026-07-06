/*SELECT setval(pg_get_serial_sequence('riwi_services', 'id'), (SELECT MAX(id) FROM riwi_services)); if u have errors to insert
use this command structure for stablish the sequence of the primary key */
-- insert new client with a services order
insert into riwi_clients (name, id_city)
values ('SteelWorks', 4);
-- service order
insert into riwi_services (service_date, hours, cost, service_type, equipement_id, id_client)
VALUES ('2026-07-06', 2, 120, 'Preventive Maintenance', 1, 11);

-- update information of a technician
update riwi_technicians
set name = 'Linda Díaz'
where id = 4;

-- delete equipment with no service orders associated
delete
from riwi_equipements
where id not in (select riwi_services.equipement_id
                 from riwi_services)