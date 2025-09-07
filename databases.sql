
-- RECIPE DATABASE - NORMALIZATION TO 3NF

-- OLD SCHEMA (Before Normalization)

-- Recipes
CREATE TABLE recipes (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    cuisine VARCHAR(50),
    vegetarian BOOLEAN DEFAULT FALSE,
    vegan BOOLEAN DEFAULT FALSE,
    needs_baking BOOLEAN DEFAULT TRUE
);

-- Categories
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL
);

-- Ingredients
CREATE TABLE ingredients (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL
);

-- Instructions
CREATE TABLE instructions (
    id SERIAL PRIMARY KEY,
    text TEXT NOT NULL
);

-- Recipe <-> Categories
CREATE TABLE recipe_categories (
    recipe_id INT REFERENCES recipes(id),
    category_id INT REFERENCES categories(id),
    PRIMARY KEY (recipe_id, category_id)
);

-- Recipe <-> Ingredients
CREATE TABLE recipe_ingredients (
    recipe_id INT REFERENCES recipes(id),
    ingredient_id INT REFERENCES ingredients(id),
    quantity DECIMAL,
    unit VARCHAR(20),
    PRIMARY KEY (recipe_id, ingredient_id)
);

-- Recipe <-> Instructions
CREATE TABLE recipe_instructions (
    recipe_id INT REFERENCES recipes(id),
    instruction_id INT REFERENCES instructions(id),
    step_number INT,
    duration_minutes INT,
    PRIMARY KEY (recipe_id, step_number)
);


-- PROBLEMS WITH OLD SCHEMA:
-- - "vegetarian", "vegan", and "needs_baking" can be calculated from data
-- - "cuisine" is plain text and can repeat

-- NEW NORMALIZED SCHEMA (3NF)

-- Start fresh
DROP TABLE IF EXISTS recipe_instructions, recipe_ingredients, recipe_categories, instructions, ingredients, categories, recipes, cuisines CASCADE;

-- Cuisines table (to avoid repeating text)
CREATE TABLE cuisines (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL
);

-- Recipes table
CREATE TABLE recipes (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    cuisine_id INT REFERENCES cuisines(id)
);

-- Categories table
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL
);

-- Ingredients table
CREATE TABLE ingredients (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL
);

-- Instructions table
CREATE TABLE instructions (
    id SERIAL PRIMARY KEY,
    text TEXT NOT NULL
);

-- Recipe <-> Categories
CREATE TABLE recipe_categories (
    recipe_id INT REFERENCES recipes(id),
    category_id INT REFERENCES categories(id),
    PRIMARY KEY (recipe_id, category_id)
);

-- Recipe <-> Ingredients
CREATE TABLE recipe_ingredients (
    recipe_id INT REFERENCES recipes(id),
    ingredient_id INT REFERENCES ingredients(id),
    quantity DECIMAL,
    unit VARCHAR(20),
    PRIMARY KEY (recipe_id, ingredient_id)
);

-- Recipe <-> Instructions
CREATE TABLE recipe_instructions (
    recipe_id INT REFERENCES recipes(id),
    instruction_id INT REFERENCES instructions(id),
    step_number INT,
    duration_minutes INT,
    PRIMARY KEY (recipe_id, step_number)
);



--  QUERIES

-- 1. Vegetarian recipes with potatoes (based on ingredients)
SELECT r.name
FROM recipes r
JOIN recipe_ingredients ri ON r.id = ri.recipe_id
JOIN ingredients i ON ri.ingredient_id = i.id
WHERE i.name = 'Potato';

-- 2. Cakes that do not need baking
-- (Assume "bake" appears in instructions)
SELECT DISTINCT r.name
FROM recipes r
JOIN recipe_categories rc ON r.id = rc.recipe_id
JOIN categories c ON rc.category_id = c.id
LEFT JOIN recipe_instructions rin ON r.id = rin.recipe_id
LEFT JOIN instructions ins ON rin.instruction_id = ins.id
WHERE c.name = 'Cake'
  

-- 3. Vegan Japanese recipes
SELECT r.id, r.name, cu.name AS cuisine
FROM recipes r
JOIN cuisines cu ON r.cuisine_id = cu.id
WHERE cu.name = 'Japanese';

-- Modifications:
-- 1. Removed derived columns (vegetarian, vegan, needs_baking) from recipes table.
-- 2. Created cuisines table and replaced cuisine text with cuisine_id (foreign key).