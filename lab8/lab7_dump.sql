SET foreign_key_checks = 0; 

-- Insert data into Category table by Hanah Rocha
INSERT INTO Category (CategoryName) VALUES
('Appetizers'), ('Main Course'), ('Desserts'), ('Salads'), ('Beverages');

-- Insert data into Category table by Areli Gonzalez 
INSERT INTO Category (CategoryName) VALUES 
('Snacks'), ('Breakfast'), ('Brunch'), ('Side Dishes'), ('Drinks'); 

-- Insert data into Category table by Vo Hong Vy Le
INSERT INTO Category (CategoryName) VALUES 
('Soups'), ('Entrees'), ('Pastries'), ('Healthy Choices'), ('Kids Menu'); 

-- Insert data into Category table by Vanessa Figueroa
INSERT INTO Category (CategoryName) VALUES
('Grilled Dishes'), ('Pasta'), ('Seafood'), ('Baked Goods'), ('Sauces');


-- Insert data into User table by Hanah Rocha
INSERT INTO User (Username, Email, Password) VALUES 
('Alice Johnson', 'alice.johnson@example.com', 'a1B2c3D4'),
('Michael Smith', 'michael.smith@example.com', 'e5F6g7H8'),
('Sophia Brown', 'sophia.brown@example.com', 'i9J0k1L2'),
('Liam Davis', 'liam.davis@example.com', 'm3N4o5P6'), 
('Emma Wilson', 'emma.wilson@example.com', 'q7R8s9T0');

-- Insert data into User table by Areli Gonzalez 
INSERT INTO User (Username, Email, Password) VALUES 
('Noah Taylor', 'noah.taylor@example.com', 'x1Y2z3A4'), 
('Mia Johnson', 'mia.johnson@example.com', 'b5C6d7E8'), 
('Oliver Lee', 'oliver.lee@example.com', 'f9G0h1I2'), 
('Ava Brown', 'ava.brown@example.com', 'j3K4l5M6'), 
('Ethan Martinez', 'ethan.martinez@example.com', 'n7O8p9Q0');

-- Insert data into User table by Vo Hong Vy Le
INSERT INTO User (Username, Email, Password) VALUES  
('Charlotte Green', 'charlotte.green@example.com', 'z2X3y4W5'),  
('James Robinson', 'james.robinson@example.com', 'u6V7w8Y9'), 
('Amelia Walker', 'amelia.walker@example.com', 'o1P2q3R4'), 
('Benjamin Harris', 'benjamin.harris@example.com', 'd5E6f7G8'),  
('Harper Clark', 'harper.clark@example.com', 'm9N0p1Q2');

-- Insert data into User table by Vanessa Figueroa
INSERT INTO User (Username, Email, Password) VALUES 
('Sophia Rodriguez', 'sophia.rodriguez@example.com', 'o3P4q5R6'), 
('Jackson Young', 'jackson.young@example.com', 't7U8v9W0'), 
('Mason Martinez', 'mason.martinez@example.com', 'x1Y2z3A5'), 
('Chloe Ramirez', 'chloe.ramirez@example.com', 'c5D6e7F8'), 
('Daniel White', 'daniel.white@example.com', 'h9I0j1K2');


-- Insert data into Ingredient table by Hanah Rocha
INSERT INTO Ingredient (IngredientName, Unit, Type) VALUES 
('Tomato', 'kg', 'Vegetable'), 
('Chicken Breast', 'g', 'Meat'), 
('Sugar', 'g', 'Condiment'), 
('Lettuce', 'head', 'Vegetable'), 
('Cheese', 'g', 'Dairy');

-- Insert data into Ingredient table by Areli Gonzalez 
INSERT INTO Ingredient (IngredientName, Unit, Type) VALUES 
('Olive Oil', 'ml', 'Condiment'), 
('Garlic', 'clove', 'Vegetable'), 
('Pasta', 'g', 'Grain'), 
('Salt', 'g', 'Condiment'), 
('Pepper', 'g', 'Condiment');

-- Insert data into Ingredient table by Vo Hong Vy Le
INSERT INTO Ingredient (IngredientName, Unit, Type) VALUES 
('Beef', 'kg', 'Meat'), 
('Taco Shells', 'unit', 'Grain'), 
('Avocado', 'unit', 'Fruit'),
('Flour', 'g', 'Grain'), 
('Eggs', 'unit', 'Dairy');

-- Insert data into Ingredient table by Vanessa Figueroa
INSERT INTO Ingredient(IngredientName, Unit, Type) VALUES
('Basil', 'g', 'Herb'), 
('Butter', 'g', 'Dairy'),
('Milk', 'ml', 'Dairy'), 
('Onion', 'unit', 'Vegetable'), 
('Soy Sauce', 'ml', 'Condiment');

-- Insert data into Recipe table by Hanah Rocha
INSERT INTO Recipe (RecipeName, Description, CookTime, Servings, Difficulty, UserID, CategoryID) VALUES
('Chicken Salad', 'A fresh salad with chicken, lettuce, and dressing.', 15, 2, 'Easy', 1, 4), 
('Spaghetti Bolognese', 'Spaghetti with a rich meat sauce.', 30, 4, 'Medium', 2, 2), 
('Chocolate Cake', 'A delicious chocolate cake for dessert.', 45, 8, 'Hard', 3, 3);

-- Insert data into Recipe table by Areli Gonzalez 
INSERT INTO Recipe (RecipeName, Description, CookTime, Servings, Difficulty, UserID, CategoryID) VALUES 
('Fruit Smoothie', 'A refreshing smoothie made with mixed fruits and yogurt.', 10, 2, 'Easy', 1, 5), 
('Vegetable Stir Fry', 'A quick stir fry with seasonal vegetables and tofu.', 20, 3, 'Medium', 2, 6), 
('Pancakes', 'Fluffy pancakes served with maple syrup.', 25, 4, 'Easy', 3, 1), 
('Grilled Cheese Sandwich', 'A classic grilled cheese sandwich with a crispy crust.', 15, 1, 'Easy', 2, 1), 
('Chocolate Chip Cookies', 'Delicious cookies loaded with chocolate chips.', 30, 12, 'Medium', 3, 3); 

-- Insert data into Recipe table by Vo Hong Vy Le
INSERT INTO Recipe (RecipeName, Description, CookTime, Servings, Difficulty, UserID, CategoryID) VALUES  
('Beef Tacos', 'Savory beef tacos topped with fresh cilantro and onions.', 20, 4, 'Easy', 1, 4), 
('Lemon Drizzle Cake', 'Moist lemon cake with a tangy glaze.', 50, 8, 'Hard', 3, 3), 
('Caesar Salad', 'Classic Caesar salad with romaine, croutons, and Caesar dressing.', 15, 2, 'Easy', 4, 5), 
('Thai Green Curry', 'Spicy Thai curry with chicken and coconut milk.', 35, 4, 'Medium', 1, 6), 
('French Toast', 'Golden French toast with a hint of cinnamon.', 15, 2, 'Easy', 2, 1); 

-- Insert data into Recipe table by Vanessa Figueroa
INSERT INTO Recipe (RecipeName, Description, CookTime, Servings, Difficulty, UserID, CategoryID) VALUES  
('Pesto Pasta', 'Pasta tossed in homemade basil pesto sauce.', 20, 2, 'Easy', 11, 2), 
('Chicken Alfredo', 'Creamy pasta with grilled chicken and parmesan cheese.', 30, 4, 'Medium', 12, 2), 
('Apple Crumble', 'Warm apple crumble topped with oat and sugar mixture.', 40, 6, 'Medium', 13, 3), 
('Greek Salad', 'A refreshing salad with cucumber, tomato, feta, and olives.', 15, 2, 'Easy', 14, 4), 
('Garlic Bread', 'Toasted bread with garlic and butter spread.', 10, 4, 'Easy', 15, 7);

-- Insert data into Review table by Hanah Rocha
INSERT INTO Review (RecipeID, UserID, ReviewDate, Rating) VALUES
(1, 1, '2024-10-15', 4.5),
(2, 2, '2024-10-16', 5.0),
(3, 3, '2024-10-17', 3.5);

-- Insert data into Review table by Areli Gonzalez 
INSERT INTO Review (RecipeID, UserID, ReviewDate, Rating) VALUES 
(4, 1, '2024-10-18', 4.0), 
(5, 2, '2024-10-19', 4.8), 
(6, 3, '2024-10-20', 5.0), 
(7, 4, '2024-10-21', 4.2), 
(8, 5, '2024-10-22', 4.7);

-- Insert data into Review table by Vo Hong Vy Le
INSERT INTO Review (RecipeID, UserID, ReviewDate, Rating) VALUES  
(9, 2, '2024-10-23', 4.3),  
(10, 4, '2024-10-24', 3.9),  
(11, 6, '2024-10-25', 5.0), 
(12, 7, '2024-10-26', 4.1),  
(13, 8, '2024-10-27', 4.6);

-- Insert data into Review table by Vanessa Figueroa
INSERT INTO Review (RecipeID, UserID, ReviewDate, Rating) VALUES 
(14, 1, '2024-10-28', 3.8), 
(15, 3, '2024-10-29', 4.5), 
(16, 4, '2024-10-30', 4.0), 
(17, 5, '2024-10-31', 4.9), 
(18, 2, '2024-11-01', 4.3);

-- Insert data into Review_Comment table by Hanah Rocha
INSERT INTO Review_Comment (ReviewID, Comment) VALUES
(1, 'Great salad! Very refreshing.'),
(2, 'Absolutely loved this recipe!'),
(3, 'The cake was good but a bit too sweet.');

-- Insert data into Review_Comment table by Areli Gonzalez 
INSERT INTO Review_Comment (ReviewID, Comment) VALUES 
(4, 'This was a game changer! Super fresh.'), 
(5, 'A delightful dish; my family loved it!'), 
(6, 'The pancakes was indulgent!'), 
(7, 'Perfect for a summer meal; highly recommend!'), 
(8, 'An instant favorite; will definitely make again!');

-- Insert data into Review_Comment table by Vo Hong Vy Le
INSERT INTO Review_Comment (ReviewID, Comment) VALUES 
(9, 'This pasta was full of flavor! A new favorite.'), 
(10, 'Loved the texture of this soup! Really comforting.'), 
(11, 'Such a rich and satisfying dish. Perfect for winter!'), 
(12, 'A beautifully spiced curry, will make this again.'), 
(13, 'Deliciously light and healthy! Perfect for lunch.');

-- Insert data into Review_Comment table by Vanessa Figueroa
INSERT INTO Review_Comment (ReviewID, Comment) VALUES 
(14, 'The pesto was incredibly flavorful, and the pasta was perfectly cooked.'), 
(15, 'Chicken Alfredo is a creamy delight! The grilled chicken was tender and juicy.'), 
(16, 'The apple crumble was a great dessert! The texture of the crumble was perfect.'), 
(17, 'Greek Salad was very refreshing! The feta added a nice touch of saltiness.');

-- Insert data into Step table by Hanah Rocha
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Chop the lettuce and tomatoes.', 1),
(2, 'Grill the chicken breast.', 1),
(3, 'Mix all ingredients and serve.', 1),
(1, 'Boil the spaghetti.', 2),
(2, 'Cook the meat sauce in a pan.', 2),
(3, 'Combine spaghetti with sauce and serve.', 2),
(1, 'Preheat the oven to 180 degrees Celsius.', 3),
(2, 'Mix all cake ingredients in a bowl.', 3),
(3, 'Bake in the oven for 30 minutes.', 3);

-- Insert data into Step table by Areli Gonzalez
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES 
(1, 'Prepare the dressing and chop mixed fruits for the Fruit Smoothie.', 4), 
(2, 'Blend the fruits until smooth.', 4), 
(1, 'Boil the spaghetti and heat olive oil in a pan.', 5), 
(2, 'Add the vegetables and stir-fry for 5 minutes.', 5), 
(1, 'Mix flour, sugar, and eggs for the Pancakes.', 6), 
(2, 'Cook until golden brown on both sides.', 6), 
(1, 'Butter the bread, place cheese, and grill.', 7), 
(1, 'Mix butter, sugars, and chocolate chips for Chocolate Chip Cookies.', 8);

-- Insert data into Step table by Vo Hong Vy Le
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES 
(1, 'Cook beef and prepare taco fillings.', 9),  
(2, 'Fill taco shells with beef, lettuce, and cheese.', 9),  
(1, 'Preheat oven and prepare cake mixture.', 10), 
(2, 'Bake the cake and prepare glaze.', 10),  
(1, 'Grill chicken and prepare salad toppings.', 11), 
(2, 'Assemble salad with lettuce, croutons, and dressing.', 11), 
(1, 'Cook chicken and prepare curry base.', 12), 
(2, 'Simmer curry and serve with rice.', 13), 
(1, 'Prepare bread and egg mixture.', 14), 
(2, 'Cook French toast and serve with syrup.', 14); 

-- Insert data into Step table by Vanessa Figueroa
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES 
(1, 'Cook pasta in salted boiling water until al dente.', 15), 
(2, 'Blend basil, garlic, pine nuts, parmesan, and olive oil to make pesto sauce.', 15), 
(3, 'Toss the pasta in the pesto sauce and serve.', 15), 
(1, 'Cook pasta according to package instructions.', 16), 
(2, 'Grill chicken breast and slice into strips.', 16), 
(3, 'Prepare the Alfredo sauce by melting butter, adding cream, and stirring in parmesan cheese.', 16), 
(4, 'Combine pasta, grilled chicken, and Alfredo sauce. Serve immediately.', 16), 
(1, 'Peel and slice apples, then place them in a baking dish.', 17), 
(2, 'Mix oats, flour, butter, sugar, and cinnamon to create the crumble topping.', 17), 
(3, 'Spread the crumble topping over the apples and bake for 40 minutes.', 17), 
(1, 'Chop cucumber, tomatoes, and olives.', 18), 
(2, 'Combine chopped vegetables with feta cheese in a bowl.', 18),
(3, 'Drizzle olive oil and lemon juice over the salad and toss.', 18), 
(1, 'Preheat oven to 375°F (190°C).', 19), 
(2, 'Spread garlic butter mixture on slices of bread.', 19), 
(3, 'Toast the bread in the oven for 10 minutes until golden and crispy.', 19);

-- Insert data into Needs table by Hanah Rocha
INSERT INTO Needs (RecipeID, IngredientID, Quantity) VALUES
(1, 4, 1),  -- Chicken Salad needs 1 head of Lettuce
(1, 1, 0.5),  -- Chicken Salad needs 0.5 kg of Tomato
(2, 2, 500),  -- Spaghetti Bolognese needs 500 g of Chicken Breast
(2, 1, 0.5),  -- Spaghetti Bolognese needs 0.5 kg of Tomato
(3, 3, 200),  -- Chocolate Cake needs 200 g of Sugar
(3, 5, 300);  -- Chocolate Cake needs 300 g of Cheese

-- Insert data into Needs table by Areli Gonzalez
INSERT INTO Needs (RecipeID, IngredientID, Quantity) VALUES 
(4, 6, 200), -- Fruit Smoothie needs 200 g of Mixed Fruits 
(4, 1, 50), -- Fruit Smoothie needs 50 g of Yogurt 
(5, 4, 1), -- Vegetable Stir Fry needs 1 head of Broccoli 
(5, 5, 300), -- Vegetable Stir Fry needs 300 g of Tofu 
(6, 2, 1), -- Pancakes need 1 cup of Milk 
(6, 3, 150), -- Pancakes need 150 g of Flour 
(7, 5, 2), -- Grilled Cheese Sandwich needs 2 slices of Bread 
(7, 1, 50); -- Grilled Cheese Sandwich needs 50 g of Cheese

-- Insert data into Needs table by Vo Hong Vy Le
INSERT INTO Needs (RecipeID, IngredientID, Quantity) VALUES 
(8, 7, 1), -- Caesar Salad needs 1 head of Romaine Lettuce 
(8, 8, 100), -- Caesar Salad needs 100 g of Croutons 
(9, 2, 200), -- Chicken Wrap needs 200 g of Grilled Chicken
(9, 9, 50), -- Chicken Wrap needs 50 g of Hummus 
(10, 3, 150), -- Smoothie Bowl needs 150 g of Granola
(11, 12, 500), -- Beef Stew needs 500 g of Beef 
(11, 13, 100), -- Beef Stew needs 100 g of Carrots 
(12, 14, 1), -- Caprese Salad needs 1 pack of Mozzarella 
(12, 2, 200), -- Caprese Salad needs 200 g of Tomatoes 
(13, 6, 100); -- Smoothie needs 100 g of Blueberries

-- Insert data into Needs table by Vanessa Figueroa
INSERT INTO Needs (RecipeID, IngredientID, Quantity) VALUES 
(14, 4, 1), -- Pesto Pasta needs 1 head of Basil 
(14, 2, 0.5), -- Pesto Pasta needs 0.5 kg of Pasta 
(15, 2, 500), -- Chicken Alfredo needs 500 g of Chicken Breast 
(15, 3, 200), -- Chicken Alfredo needs 200 g of Parmesan Cheese 
(16, 1, 6), -- Apple Crumble needs 6 Apples 
(16, 3, 150), -- Apple Crumble needs 150 g of Oats 
(17, 1, 0.5), -- Greek Salad needs 0.5 kg of Cucumber 
(17, 5, 100); -- Greek Salad needs 100 g of Feta Cheese


SET foreign_key_checks = 1; 
