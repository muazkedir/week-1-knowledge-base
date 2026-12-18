# Knowledge Base database design

This design has exactly five tables. The editable ERD is in [`erd.mmd`](erd.mmd). Its names and column names are the names to use in the later PostgreSQL schema.

## Tables and columns

`bigint GENERATED ALWAYS AS IDENTITY` is used for generated identifiers. It gives each row a database-generated integer key without needing UUID setup. Timestamps use `timestamptz` so PostgreSQL stores an unambiguous instant.

### `users`

Stores the people who write documents.

| Column | PostgreSQL type | Rules | Purpose |
| --- | --- | --- | --- |
| `id` | `bigint` | Primary key, generated identity | Stable identifier referenced by documents. |
| `full_name` | `varchar(120)` | NOT NULL; trimmed value must not be empty | Name shown as the document author. |
| `email` | `varchar(254)` | NOT NULL, UNIQUE; trimmed value must not be empty | Login/contact address; uniqueness prevents duplicate accounts. |
| `password_hash` | `text` | NOT NULL; must not be empty | Stores a password hash, never the plain password. |
| `created_at` | `timestamptz` | NOT NULL, default `CURRENT_TIMESTAMP` | When the account was created. |
| `updated_at` | `timestamptz` | NOT NULL, default `CURRENT_TIMESTAMP` | When the account was last updated; application logic should refresh it on edits. |

### `categories`

Stores the single broad classification assigned to each document.

| Column | PostgreSQL type | Rules | Purpose |
| --- | --- | --- | --- |
| `id` | `bigint` | Primary key, generated identity | Referenced by documents. |
| `name` | `varchar(100)` | NOT NULL, UNIQUE; trimmed value must not be empty | Human-readable category name. |
| `slug` | `varchar(120)` | NOT NULL, UNIQUE; trimmed value must not be empty | Stable URL-friendly category identifier. |
| `description` | `text` | Nullable | Optional explanation of the category. |
| `created_at` | `timestamptz` | NOT NULL, default `CURRENT_TIMESTAMP` | When the category was created. |

### `tags`

Stores reusable labels that can be attached to many documents.

| Column | PostgreSQL type | Rules | Purpose |
| --- | --- | --- | --- |
| `id` | `bigint` | Primary key, generated identity | Referenced by document_tags. |
| `name` | `varchar(50)` | NOT NULL, UNIQUE; trimmed value must not be empty | Human-readable label, unique so the same tag is not duplicated. |
| `slug` | `varchar(60)` | NOT NULL, UNIQUE; trimmed value must not be empty | Stable URL-friendly tag identifier. |
| `created_at` | `timestamptz` | NOT NULL, default `CURRENT_TIMESTAMP` | When the tag was created. |

### `documents`

Stores the knowledge base content. Each document has one author and one category.

| Column | PostgreSQL type | Rules | Purpose |
| --- | --- | --- | --- |
| `id` | `bigint` | Primary key, generated identity | Stable document identifier. |
| `user_id` | `bigint` | NOT NULL, foreign key to `users.id` | Identifies the author. |
| `category_id` | `bigint` | NOT NULL, foreign key to `categories.id` | Identifies its one category. |
| `title` | `varchar(200)` | NOT NULL; trimmed value must not be empty | Heading displayed to readers. |
| `slug` | `varchar(220)` | NOT NULL, UNIQUE; trimmed value must not be empty | Unique URL-friendly document identifier. |
| `content` | `text` | NOT NULL; must not be empty | Main body of the support document. |
| `status` | `varchar(20)` | NOT NULL, default `'draft'`; CHECK allows only `draft`, `published`, `archived` | Controls the document's publication state. |
| `published_at` | `timestamptz` | Nullable | Publication time; NULL while unpublished. |
| `created_at` | `timestamptz` | NOT NULL, default `CURRENT_TIMESTAMP` | When the document was created. |
| `updated_at` | `timestamptz` | NOT NULL, default `CURRENT_TIMESTAMP` | When the document was last edited. |

### `document_tags`

Joins documents to tags. A row means that one tag is applied to one document.

| Column | PostgreSQL type | Rules | Purpose |
| --- | --- | --- | --- |
| `document_id` | `bigint` | NOT NULL, part of composite primary key; foreign key to `documents.id` | Which document receives the tag. |
| `tag_id` | `bigint` | NOT NULL, part of composite primary key; foreign key to `tags.id` | Which tag is applied. |
| `assigned_at` | `timestamptz` | NOT NULL, default `CURRENT_TIMESTAMP` | When this tag was attached. |

The composite primary key is **(`document_id`, `tag_id`)**. It makes the pair unique, so the same tag cannot be attached to the same document twice, while either identifier can appear in many different pairs.

## Relationships and cardinality

The ERD uses crow's foot notation: `||` means exactly one, and `o{` means zero or many.

- **`users` to `documents` (one-to-many):** a user can author zero or many documents; every document must have exactly one author (`documents.user_id`). Deleting a user should be restricted while their documents exist, preserving authorship history.
- **`categories` to `documents` (one-to-many):** a category can classify zero or many documents; every document has exactly one category (`documents.category_id`). Deleting a category used by a document should be restricted.
- **`documents` to `tags` (many-to-many):** a document can have zero or many tags, and a tag can label zero or many documents. `document_tags` resolves this relationship into two one-to-many relationships. Deleting a document or tag can cascade to its join rows because those rows have no meaning without both parents.

## Constraints and 3NF

Every primary key is unique and not null. Foreign keys enforce that referenced users, categories, documents, and tags exist. Required values use `NOT NULL`; unique email, slugs, names, and the join pair prevent accidental duplicates. Checks reject blank text for required human-entered values and restrict `documents.status` to the three supported values. The future schema should use `ON DELETE RESTRICT` for `documents.user_id` and `documents.category_id`, and `ON DELETE CASCADE` for both foreign keys in `document_tags`.

This design follows **Third Normal Form (3NF)**:

1. Each column holds one value, and each table has a key (1NF).
2. In `document_tags`, the only non-key value, `assigned_at`, describes the whole document/tag assignment; it does not depend on just one part of the composite key (2NF).
3. Descriptive facts live with the entity they describe. A user's email is stored only in `users`; category details only in `categories`; tag details only in `tags`; document content only in `documents`. Documents keep foreign keys rather than copies of author/category names, so there are no transitive dependencies or update anomalies (3NF).

The unique slugs, names, and email are candidate keys; the numeric `id` columns are the chosen primary keys for those entity tables.

## Exporting `docs/erd.png`

From the project root, install Mermaid CLI if needed and render the editable source:

```sh
npm install --global @mermaid-js/mermaid-cli
mmdc -i docs/erd.mmd -o docs/erd.png
```

The PNG is an export; make edits in `docs/erd.mmd` and rerun the render command to refresh it. The Mermaid CLI installation may require Node.js and npm.
