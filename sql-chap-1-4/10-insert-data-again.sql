-- INSERT INTO employers (company_name, company_address, yearly_revenue) 
-- VALUES
--   (
--     'Skyline Logistics', 
--     '12 Industrial Way, Berlin', 
--     12.50
--   ),
--   (
--     'CyberNode Systems', 
--     'Tech Plaza 1, San Francisco', 
--     45.80
--   ),
--   (
--     'Deutsch-Bridge Academy', 
--     'Königsallee 45, Düsseldorf', 
--     2.10
--   ),
--   (
--     'GreenFlow Automation', 
--     'Green Garden 8, London', 
--     0.95
--   ),
--   (
--     'OmniVect AI', 
--     'Innovation Lab 4, Austin', 
--     7.30
--   );
INSERT INTO conversation (user_name, employers_name, message)
VALUES(
    'Mike Scharz',
    'Skyline Logistics',
    'Hello i love learing about postgres'
  ),
  (
    'Steve Rogers',
    'CyberNode Systems"',
    'Too legit to quit'
  )