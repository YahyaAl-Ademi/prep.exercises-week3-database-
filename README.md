# Recipe Database (Normalized to 3NF)

This is a simple recipe database example that shows how to **normalize a database** to **Third Normal Form (3NF)**.

---

## Normalization Levels

| Normal Form | Status    | Notes                                                                 |
| ----------- | --------- | --------------------------------------------------------------------- |
| **1NF**     | OK         | All data is atomic, every table has a primary key.                   |
| **2NF**     | OK         | No partial dependencies.                                             |
| **3NF**     |  Almost    | Removed columns that can be calculated (`vegetarian`, `vegan`, `needs_baking`). |

---

## Changes Made
1. Removed `vegetarian`, `vegan`, and `needs_baking` (derived fields).
2. Added a `cuisines` table to replace repeated cuisine text.
3. Kept junction tables for many-to-many relationships.

---

## Files
- **database.sql**: Full schema (old + new) and example queries.

---
