-- /* 
-- 📚 QUICK REFERENCE: JOINS & HIERARCHIES
-- =========================================================================
-- Concept         Role                 The "Red Pill" Reality
-- ----------      -------              ---------------------
-- LEFT JOIN       The Anchor           Keeps the primary table visible. If Max 
--                                      has no project, he stays (NULLs appear).

-- INNER JOIN      The Filter           Only shows complete links. If a link is 
--                                      missing, the row is deleted from reality.

-- TRIPLE JOIN     The Trace            Chaining multiple links (A -> B -> C) to 
--                                      find data across the entire simulation.
-- =========================================================================
-- */

-- -- =========================================================================
-- -- TASK 1: THE TOTAL CENSUS (M:N LEFT JOIN)
-- -- =========================================================================
-- -- 💊 THE REALIZATION: "No Employee Left Behind."
-- -- Use this for HR Dashboards. It shows every employee, even those 
-- -- with ZERO projects (project_name will be NULL).

-- SELECT e.id AS employee_id, e.first_name, e.last_name, e.email, p.title AS project_name
-- FROM employees AS e
-- LEFT JOIN projects_employees AS pe ON pe.employee_id = e.id
-- LEFT JOIN projects AS p           ON pe.project_id = p.id;


-- -- =========================================================================
-- -- TASK 2: THE ACTIVE SQUAD (M:N INNER JOIN)
-- -- =========================================================================
-- -- 💊 THE REALIZATION: "Strict Reality."
-- -- Filters out anyone not working. If a user isn't in the bridge table, 
-- -- they vanish. Use this for "Active Workload" reports.

-- SELECT e.id AS employee_id, e.first_name, e.last_name, e.email, p.title AS project_name
-- FROM employees AS e
-- INNER JOIN projects_employees AS pe ON pe.employee_id = e.id
-- INNER JOIN projects AS p            ON pe.project_id = p.id;


-- -- =========================================================================
-- -- TASK 3: TARGETED X-RAY (FILTERING)
-- -- =========================================================================
-- -- 💊 THE REALIZATION: Zooming in on specific nodes. 
-- -- We see exactly what ID 1 and ID 2 are doing.

-- SELECT e.id AS employee_id, e.first_name, e.last_name, e.email, p.title AS project_name
-- FROM employees AS e
-- LEFT JOIN projects_employees AS pe ON pe.employee_id = e.id
-- LEFT JOIN projects AS p           ON pe.project_id = p.id
-- WHERE e.id = 1 OR e.id = 2;


-- -- =========================================================================
-- -- TASK 4: SURGICAL DEPARTMENT STRIKE (1:N INNER JOIN)
-- -- =========================================================================
-- -- 💊 THE REALIZATION: Red Pill Speed ⚡.
-- -- We filter by 't.id = 2' (Integer) instead of 't.name' (String). 
-- -- Machines compare numbers in 1 cycle; strings take many.

-- SELECT e.id AS employee_id, e.first_name, e.last_name, e.email, t.name AS team_name
-- FROM employees AS e
-- INNER JOIN teams AS t ON t.id = e.team_id
-- WHERE t.id = 2;


-- -- =========================================================================
-- -- TASK 5: THE PHYSICAL TRACE (TRIPLE JOIN)
-- -- =========================================================================
-- -- 🎯 THE GOAL: Find every employee working in 'Research Lab' (Building 3).
-- -- 💊 THE REALIZATION: You are jumping through two hoops: 
-- -- Employee -> Team -> Building. 

SELECT 
    e.first_name, 
    e.last_name, 
    t.name AS team_name, 
    cb.name AS building_name
FROM employees AS e 
INNER JOIN teams AS t             ON t.id = e.team_id
INNER JOIN company_buildings AS cb ON cb.id = t.building_id
WHERE cb.id = 3 -- ⚡ Red Pill: Filter by ID for maximum performance
ORDER by e.last_name DESC