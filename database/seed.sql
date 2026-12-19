-- Repeatable sample data for the Knowledge Base / Support Docs API.
-- No IDs are hard-coded: foreign keys are resolved through unique emails and
-- slugs. ON CONFLICT DO NOTHING keeps reruns from creating duplicate rows.
-- The shared sample password hash is for seed data only; replace it before
-- using these accounts in an authentication flow.

BEGIN;

INSERT INTO users (full_name, email, password_hash) VALUES
    ('Maya Chen', 'maya.chen@example.edu', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy'),
    ('Ethan Brooks', 'ethan.brooks@example.edu', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy'),
    ('Amina Yusuf', 'amina.yusuf@example.edu', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy'),
    ('Lucas Ferreira', 'lucas.ferreira@example.edu', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy'),
    ('Priya Nair', 'priya.nair@example.edu', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy')
ON CONFLICT DO NOTHING;

INSERT INTO categories (name, slug, description) VALUES
    ('Python Programming', 'python-programming', 'Python language fundamentals, tools, and practical programming patterns.'),
    ('Django Development', 'django-development', 'Building and maintaining web applications with Django.'),
    ('Databases', 'databases', 'Relational database design, PostgreSQL, and SQL.'),
    ('API Development', 'api-development', 'Designing, implementing, and documenting web APIs.'),
    ('Software Engineering', 'software-engineering', 'Testing, collaboration, delivery, and maintainable software practices.')
ON CONFLICT DO NOTHING;

INSERT INTO tags (name, slug) VALUES
    ('Python', 'python'),
    ('Django', 'django'),
    ('PostgreSQL', 'postgresql'),
    ('REST API', 'rest-api'),
    ('Authentication', 'authentication'),
    ('Normalization', 'normalization'),
    ('SQL Joins', 'sql-joins'),
    ('Postman', 'postman'),
    ('Testing', 'testing'),
    ('Software Design', 'software-design'),
    ('Security', 'security'),
    ('Deployment', 'deployment')
ON CONFLICT DO NOTHING;

-- Resolve authors and categories by their unique natural identifiers. These
-- are intentionally INSERT ... SELECT statements so generated IDs remain safe.
WITH document_rows (author_email, category_slug, title, slug, content, status, published_at) AS (
    VALUES
        ('maya.chen@example.edu', 'python-programming', 'Python Virtual Environments Explained', 'python-virtual-environments', 'A virtual environment gives each Python project its own installed packages. Create one with python -m venv .venv, activate it for your shell, and install dependencies with python -m pip. Record project dependencies in a requirements file so another developer can recreate the environment.', 'published', TIMESTAMPTZ '2026-09-02 09:00:00+00'),
        ('ethan.brooks@example.edu', 'python-programming', 'Organizing a Small Python Package', 'organizing-python-package', 'Group related code into modules with clear responsibilities. Add an __init__.py when you want a regular package, keep public functions easy to find, and separate command-line entry points from reusable logic. A predictable structure makes testing and future changes easier.', 'published', TIMESTAMPTZ '2026-09-04 09:00:00+00'),
        ('amina.yusuf@example.edu', 'python-programming', 'Python Exceptions and Helpful Error Messages', 'python-exceptions-helpful-errors', 'Use exceptions to report conditions a caller can handle. Catch the narrow exception you expect, add context when raising a new error, and avoid swallowing failures with a bare except. Clear messages should explain what went wrong and what input or action can be corrected.', 'published', TIMESTAMPTZ '2026-09-06 09:00:00+00'),
        ('lucas.ferreira@example.edu', 'django-development', 'Starting a Django Project and App', 'starting-django-project-and-app', 'A Django project configures the full site, while an app groups a reusable feature such as support articles. Start a project with django-admin startproject, create an app with manage.py startapp, add it to INSTALLED_APPS, and run migrations before starting the development server.', 'published', TIMESTAMPTZ '2026-09-08 09:00:00+00'),
        ('priya.nair@example.edu', 'django-development', 'Django Models and Database Migrations', 'django-models-and-migrations', 'Models describe application data as Python classes and fields. After changing a model, run makemigrations to create a migration file, inspect the generated operations, and run migrate to apply them. Commit migration files so every environment can reach the same database structure.', 'published', TIMESTAMPTZ '2026-09-10 09:00:00+00'),
        ('maya.chen@example.edu', 'django-development', 'Django Views, URLs, and Templates', 'django-views-urls-templates', 'A URL pattern routes a request to a view. The view validates inputs and gathers the data needed for a response; a template can render that data into HTML. Keeping routing, request handling, and presentation responsibilities clear makes Django applications easier to maintain.', 'published', TIMESTAMPTZ '2026-09-12 09:00:00+00'),
        ('ethan.brooks@example.edu', 'databases', 'PostgreSQL Roles and Database Connections', 'postgresql-roles-and-connections', 'PostgreSQL roles control who can connect and what actions they can perform. Create a dedicated application role with only the required privileges, keep credentials outside source control, and configure the client with the database name, host, port, username, and password.', 'published', TIMESTAMPTZ '2026-09-14 09:00:00+00'),
        ('amina.yusuf@example.edu', 'databases', 'Database Normalization Through Third Normal Form', 'database-normalization-third-normal-form', 'Normalization organizes facts so each is stored in one appropriate place. First normal form uses atomic values, second normal form removes dependencies on only part of a composite key, and third normal form removes dependencies through another non-key column. Foreign keys connect related facts without copying them.', 'published', TIMESTAMPTZ '2026-09-16 09:00:00+00'),
        ('lucas.ferreira@example.edu', 'databases', 'SQL INNER JOIN and LEFT JOIN', 'sql-inner-join-left-join', 'An INNER JOIN returns rows with matching keys on both sides. A LEFT JOIN keeps every row from the left table and fills right-side columns with NULL when no match exists. Join on related key columns and qualify column names to make queries clear when tables share names.', 'published', TIMESTAMPTZ '2026-09-18 09:00:00+00'),
        ('priya.nair@example.edu', 'databases', 'Choosing PostgreSQL Constraints', 'choosing-postgresql-constraints', 'Use primary keys to identify rows, foreign keys to require valid references, NOT NULL for required values, UNIQUE to prevent duplicate candidate values, and CHECK for rules on a row. Constraints keep invalid data out even when writes come from different parts of an application.', 'published', TIMESTAMPTZ '2026-09-20 09:00:00+00'),
        ('maya.chen@example.edu', 'api-development', 'REST Resource Naming and HTTP Methods', 'rest-resource-naming-http-methods', 'Name API paths around resources, usually as plural nouns such as /documents. Use GET to read, POST to create, PUT or PATCH to update, and DELETE to remove. Return status codes that describe the outcome and keep request and response formats consistent across endpoints.', 'published', TIMESTAMPTZ '2026-09-22 09:00:00+00'),
        ('ethan.brooks@example.edu', 'api-development', 'Designing Consistent JSON API Errors', 'consistent-json-api-errors', 'A useful API error includes an appropriate HTTP status, a stable machine-readable code, and a short human-readable message. Validation errors can identify affected fields. Do not include stack traces, credentials, or internal implementation details in responses sent to clients.', 'published', TIMESTAMPTZ '2026-09-24 09:00:00+00'),
        ('amina.yusuf@example.edu', 'api-development', 'Token Authentication for API Clients', 'token-authentication-api-clients', 'Token authentication lets an API identify a client without sending a password on every request. Require HTTPS, validate tokens on protected routes, set sensible expiration and revocation rules, and avoid logging authorization headers. Return 401 for missing or invalid credentials and 403 when access is denied.', 'published', TIMESTAMPTZ '2026-09-26 09:00:00+00'),
        ('lucas.ferreira@example.edu', 'api-development', 'Testing API Requests with Postman', 'testing-api-requests-postman', 'Create a Postman collection for related endpoints and store the base URL in an environment variable. Add requests with representative headers and JSON bodies, then write assertions for status codes and response fields. Keep secrets in local or managed variables rather than sharing them in exported collections.', 'published', TIMESTAMPTZ '2026-09-28 09:00:00+00'),
        ('priya.nair@example.edu', 'api-development', 'Pagination for Growing API Collections', 'pagination-growing-api-collections', 'Pagination limits the number of records returned in one response. A simple page and page-size approach is easy to understand; cursor pagination can be more stable as records change. Set a maximum page size, include navigation or cursor details, and use deterministic ordering.', 'published', TIMESTAMPTZ '2026-09-30 09:00:00+00'),
        ('maya.chen@example.edu', 'software-engineering', 'Writing Maintainable Automated Tests', 'writing-maintainable-automated-tests', 'A good automated test checks one behavior and explains its intent through its name. Arrange the necessary data, perform the action, and assert the observable result. Keep tests isolated from one another and use small fixtures so failures point clearly to the behavior that changed.', 'published', TIMESTAMPTZ '2026-10-02 09:00:00+00'),
        ('ethan.brooks@example.edu', 'software-engineering', 'Code Review Checklist for Small Changes', 'code-review-checklist-small-changes', 'Review whether a change solves the stated problem, handles important edge cases, and fits the surrounding design. Check tests and documentation, look for security or data migration concerns, and ask focused questions. Reviews work best when feedback is specific, respectful, and actionable.', 'published', TIMESTAMPTZ '2026-10-04 09:00:00+00'),
        ('amina.yusuf@example.edu', 'software-engineering', 'Environment Variables and Secret Management', 'environment-variables-secret-management', 'Configuration such as database URLs can vary between development and production. Read it from the environment and provide a safe example file listing required variable names without real secrets. Restrict access to production credentials and rotate them if they are exposed.', 'published', TIMESTAMPTZ '2026-10-06 09:00:00+00'),
        ('lucas.ferreira@example.edu', 'software-engineering', 'Planning a Safe Database Migration', 'planning-safe-database-migration', 'Before a migration, review its effects on existing data and estimate locking or downtime. Back up important data, test the migration against a representative database, and plan how to recover if it fails. Prefer small, reversible steps for changes to heavily used tables.', 'draft', NULL),
        ('priya.nair@example.edu', 'software-engineering', 'Documenting an API for New Contributors', 'documenting-api-for-new-contributors', 'An API guide should explain setup, authentication, endpoints, request examples, response shapes, and common errors. Keep examples consistent with the implemented behavior and include a short path for running the service locally. Review documentation when routes or validation rules change.', 'archived', NULL)
)
INSERT INTO documents (user_id, category_id, title, slug, content, status, published_at)
SELECT u.id, c.id, d.title, d.slug, d.content, d.status, d.published_at
FROM document_rows AS d
JOIN users AS u ON u.email = d.author_email
JOIN categories AS c ON c.slug = d.category_slug
ON CONFLICT DO NOTHING;

-- Link each seeded document to multiple seeded tags. Resolving by unique slugs
-- avoids assumptions about identity values and remains safe on subsequent runs.
WITH tag_assignments (document_slug, tag_slug) AS (
    VALUES
        ('python-virtual-environments', 'python'), ('python-virtual-environments', 'deployment'), ('python-virtual-environments', 'software-design'),
        ('organizing-python-package', 'python'), ('organizing-python-package', 'software-design'), ('organizing-python-package', 'testing'),
        ('python-exceptions-helpful-errors', 'python'), ('python-exceptions-helpful-errors', 'testing'),
        ('starting-django-project-and-app', 'django'), ('starting-django-project-and-app', 'python'), ('starting-django-project-and-app', 'deployment'),
        ('django-models-and-migrations', 'django'), ('django-models-and-migrations', 'postgresql'), ('django-models-and-migrations', 'normalization'),
        ('django-views-urls-templates', 'django'), ('django-views-urls-templates', 'rest-api'), ('django-views-urls-templates', 'software-design'),
        ('postgresql-roles-and-connections', 'postgresql'), ('postgresql-roles-and-connections', 'security'),
        ('database-normalization-third-normal-form', 'postgresql'), ('database-normalization-third-normal-form', 'normalization'), ('database-normalization-third-normal-form', 'software-design'),
        ('sql-inner-join-left-join', 'postgresql'), ('sql-inner-join-left-join', 'sql-joins'),
        ('choosing-postgresql-constraints', 'postgresql'), ('choosing-postgresql-constraints', 'normalization'), ('choosing-postgresql-constraints', 'security'),
        ('rest-resource-naming-http-methods', 'rest-api'), ('rest-resource-naming-http-methods', 'software-design'),
        ('consistent-json-api-errors', 'rest-api'), ('consistent-json-api-errors', 'testing'), ('consistent-json-api-errors', 'security'),
        ('token-authentication-api-clients', 'rest-api'), ('token-authentication-api-clients', 'authentication'), ('token-authentication-api-clients', 'security'),
        ('testing-api-requests-postman', 'rest-api'), ('testing-api-requests-postman', 'postman'), ('testing-api-requests-postman', 'testing'),
        ('pagination-growing-api-collections', 'rest-api'), ('pagination-growing-api-collections', 'postgresql'),
        ('writing-maintainable-automated-tests', 'testing'), ('writing-maintainable-automated-tests', 'python'), ('writing-maintainable-automated-tests', 'software-design'),
        ('code-review-checklist-small-changes', 'testing'), ('code-review-checklist-small-changes', 'software-design'),
        ('environment-variables-secret-management', 'security'), ('environment-variables-secret-management', 'deployment'),
        ('planning-safe-database-migration', 'postgresql'), ('planning-safe-database-migration', 'testing'), ('planning-safe-database-migration', 'deployment'),
        ('documenting-api-for-new-contributors', 'rest-api'), ('documenting-api-for-new-contributors', 'software-design')
)
INSERT INTO document_tags (document_id, tag_id)
SELECT d.id, t.id
FROM tag_assignments AS a
JOIN documents AS d ON d.slug = a.document_slug
JOIN tags AS t ON t.slug = a.tag_slug
ON CONFLICT DO NOTHING;

COMMIT;
