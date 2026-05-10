SET foreign_key_checks = 0; 

-- Insert data into Recipe table by Hanah Rocha
INSERT INTO Recipe (RecipeName, Description, CookTime, Servings, Difficulty, UserID, CategoryID) VALUES
('Chicken Salad', 'A fresh salad with chicken, lettuce, and dressing.', 15, 2, 'Easy', 1, 4), 
('Spaghetti Bolognese', 'Spaghetti with a rich meat sauce.', 30, 4, 'Medium', 2, 2), 
('Chocolate Cake', 'A delicious chocolate cake for dessert.', 45, 8, 'Hard', 3, 3),
('Butter Chicken', 'Creamy Indian butter chicken served with rice or naan.', 40, 4, 'Medium', 4, 12), 
('Berry Parfait', 'Layers of fresh berries, yogurt, and granola for a healthy dessert.', 10, 2, 'Easy', 5, 14);

-- Insert data into Recipe table by Areli Gonzalez 
INSERT INTO Recipe (RecipeName, Description, CookTime, Servings, Difficulty, UserID, CategoryID) VALUES 
('Fruit Smoothie', 'A refreshing smoothie made with mixed fruits and yogurt.', 10, 2, 'Easy',16, 5), 
('Vegetable Stir Fry', 'A quick stir fry with seasonal vegetables and tofu.', 20, 3, 'Medium',17, 14), 
('Pancakes', 'Fluffy pancakes served with maple syrup.', 25, 4, 'Easy',18, 7), 
('Grilled Cheese Sandwich', 'A classic grilled cheese sandwich with a crispy crust.', 15, 1, 'Easy',19, 1), 
('Chocolate Chip Cookies', 'Delicious cookies loaded with chocolate chips.', 30, 12, 'Medium',20, 3); 

-- Insert data into Recipe table by Vo Hong Vy Le
INSERT INTO Recipe (RecipeName, Description, CookTime, Servings, Difficulty, UserID, CategoryID) VALUES  
('Beef Tacos', 'Savory beef tacos topped with fresh cilantro and onions.', 20, 4, 'Easy', 6,16),
('Lemon Drizzle Cake', 'Moist lemon cake with a tangy glaze.', 50, 8, 'Hard', 7,3), 
('Caesar Salad', 'Classic Caesar salad with romaine, croutons, and Caesar dressing.', 15, 2, 'Easy', 4, 4), 
('Thai Green Curry', 'Spicy Thai curry with chicken and coconut milk.', 35, 4, 'Medium', 8, 12), 
('French Toast', 'Golden French toast with a hint of cinnamon.', 15, 2, 'Easy', 9, 8); 

-- Insert data into Recipe table by Vanessa Figueroa
INSERT INTO Recipe (RecipeName, Description, CookTime, Servings, Difficulty, UserID, CategoryID) VALUES  
('Pesto Pasta', 'Pasta tossed in homemade basil pesto sauce.', 20, 2, 'Easy', 11, 17), 
('Chicken Alfredo', 'Creamy pasta with grilled chicken and parmesan cheese.', 30, 4, 'Medium', 12, 17), 
('Apple Crumble', 'Warm apple crumble topped with oat and sugar mixture.', 40, 6, 'Medium', 13, 3), 
('Greek Salad', 'A refreshing salad with cucumber, tomato, feta, and olives.', 15, 2, 'Easy', 14, 4), 
('Garlic Bread', 'Toasted bread with garlic and butter spread.', 10, 4, 'Easy', 15, 9);

SET foreign_key_checks = 1; 
