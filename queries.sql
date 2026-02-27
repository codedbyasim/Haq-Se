-- Tool: company_search
FROM companies*
| WHERE name LIKE ?name OR search_keywords LIKE ?name
| KEEP name, support_email, refund_policy, actionable_clause, terms_link, support_page
| LIMIT 1

-- Tool: pakistan_rights_search
FROM pakistanlaws*
| WHERE title LIKE ?query OR description LIKE ?query OR name LIKE ?query
| KEEP name, title, clause, description, proof
| LIMIT 3

-- Tool: usa_rights_search
FROM usalaws*
| WHERE title LIKE ?query OR description LIKE ?query OR name LIKE ?query
| KEEP name, title, clause, description, proof
| LIMIT 3

-- Alternative Multi-Index Search Query (Handling Data Type Conflicts)
FROM pakistanlaws*, usalaws*
| WHERE TO_STRING(title) LIKE ?query OR TO_STRING(description) LIKE ?query OR TO_STRING(name) LIKE ?query
| KEEP name, title, clause, description, proof
| LIMIT 3
