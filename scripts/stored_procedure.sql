CREATE OR REPLACE FUNCTION get_technicians(technician_id INT DEFAULT NULL)
    RETURNS TABLE(
                     id INT,
                     name VARCHAR
                 )
AS $$
BEGIN
    RETURN QUERY
        SELECT
            t.id,
            t.name
        FROM riwi_technicians t
        WHERE technician_id IS NULL
           OR t.id = technician_id;
END;
$$
    LANGUAGE plpgsql;


select * from get_technicians(4)
