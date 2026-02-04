/* 
📚 STAGE 23: THE X-RAY QUERY (Introspection)
=========================================================================
Part of Query        Meaning                The "Red Pill" Reality
----------           -------                ---------------------
conname              Constraint Name        The official name of the "bouncer" 
                                            (e.g., 'coaches_team_id_fkey').

pg_get_constraintdef Reconstruct Logic      A function that turns internal 
                                            machine code back into SQL text.

pg_constraint        The Registry           The system table where Postgres 
                                            stores every rule in existence.

::regclass           The ID Resolver        A "Cast" that finds the hidden ID 
                                            of the 'coaches' table.
=========================================================================
*/

SELECT 
    conname AS constraint_name, 
    pg_get_constraintdef(oid) AS constraint_definition
FROM 
    pg_constraint 
WHERE 
    conrelid = 'coaches'::regclass;