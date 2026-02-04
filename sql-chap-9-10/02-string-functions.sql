/* 
 📚 STAGE 46: TEXTUAL RECONSTRUCTION
 =========================================================================
 Function        Role                 The "Red Pill" Reality
 ----------      -------              ---------------------
 ||              Pipe Concatenation   Postgres-specific shorthand to glue 
                                      strings. ⚠️ Warning: NULL + 'string' = NULL.

 CONCAT(a, b)    Safe Handshake       Glues strings together and safely 
                                      ignores NULL values.

 LOWER / UPPER   Case Normalization   Forces text to a standard frequency. 
                                      Crucial for case-insensitive searches.

 LENGTH(str)     Density Audit        Measures the characters. Used to 
                                      detect "Ghost" data or short inputs.

 TRIM(str)       The Bouncer          Rips away unnecessary spaces (Leading, 
                                      Trailing, or Both) from the identity.
 =========================================================================
*/

-- =========================================================================
-- 1. CONCATENATION (Stitching the Construct)
-- =========================================================================

-- 🎯 THE SHORTHAND PIPE: Native Postgres way
SELECT (first_name || ' ' || last_name) AS full_name FROM memberships;

-- 🎯 THE SAFE CONCAT: 
-- Use this if columns might be NULL. It won't break the string.
SELECT CONCAT('$ ', price) FROM memberships;


-- =========================================================================
-- 2. CASE NORMALIZATION (Searching the Matrix)
-- =========================================================================
-- 🎯 THE UNIFORM DNA: 
-- We force the input to LOWER or UPPER before saving so that 
-- future searches are predictable. 

INSERT INTO memberships (first_name, last_name, gender, price, billing_frequency)
VALUES (
    'John', 
    'Doe', 
    LOWER('DivErs'), -- 💊 Result: 'divers'
    19.99, 
    12
);


-- =========================================================================
-- 3. DIAGNOSTICS & CLEANING (The X-Ray)
-- =========================================================================

-- 🎯 LENGTH: Finding "Weak" Identities
-- Answers: "Show me everyone with a short last name."
SELECT * FROM memberships WHERE LENGTH(last_name) < 4;

-- 🎯 TRIM: Eliminating the "Space Glitch"
-- We rip trailing spaces from ' male   ' so the DB stores ' male'.
INSERT INTO memberships (first_name, last_name, gender, price, billing_frequency)
VALUES (
    'Monti', 
    'Durns', 
    TRIM(TRAILING ' ' FROM ' male   '), 
    199.99, 
    1
);

-- 🎯 VERIFICATION: Proving the cleanup worked
SELECT LENGTH(gender) FROM memberships WHERE first_name = 'Monti';
-- 💊 Result: 4 (If it was 7, the trim failed).