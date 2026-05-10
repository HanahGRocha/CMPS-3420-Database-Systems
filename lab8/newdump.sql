SET foreign_key_checks = 0; 

-- 30 New Recipes
INSERT INTO Recipe (RecipeName, Description, CookTime, Servings, Difficulty, UserID, CategoryID) VALUES 
('Bruschetta', 'Grilled bread topped with tomatoes, garlic, and basil', 10, 4, 'Easy', 3, 1),
('Stuffed Mushrooms', 'Mushrooms filled with cream cheese and breadcrumbs', 25, 6, 'Medium', 6, 1),
('Spring Rolls', 'Fresh veggies wrapped in rice paper served with peanut sauce', 20, 4, 'Medium', 8, 1),
('Shepherd’s Pie', 'Ground meat and veggies topped with mashed potatoes', 60, 6, 'Medium', 4, 2),
('Teriyaki Chicken', 'Grilled chicken glazed with teriyaki sauce', 30, 4, 'Medium', 7, 2),
('Vegetarian Lasagna', 'Layers of pasta, ricotta, and roasted vegetables', 60, 8, 'Medium', 9, 2),
('Beef Wellington', 'Tenderloin wrapped in puff pastry with mushroom duxelles', 90, 4, 'Hard', 10, 2),
('Eggplant Parmesan', 'Breaded eggplant baked with marinara and mozzarella', 50, 4, 'Medium', 12, 17),
('Pad Thai', 'Stir-fried noodles with shrimp, tofu, and tamarind sauce', 25, 4, 'Medium', 18, 18),
('Tiramisu', 'Coffee-soaked ladyfingers layered with mascarpone', 30, 8, 'Medium', 5, 3),
('Pavlova', 'Meringue dessert topped with cream and fresh fruits', 45, 6, 'Hard', 14, 3),
('Banoffee Pie', 'A pie with bananas, cream, and toffee', 20, 8, 'Easy', 16, 3),
('Creme Brulee', 'Rich custard topped with a caramelized sugar crust', 50, 6, 'Hard', 19, 3),
('Raspberry Sorbet', 'Light and refreshing raspberry frozen dessert', 10, 4, 'Easy', 15, 3),
('Quinoa Salad', 'Quinoa mixed with cucumbers, tomatoes, and feta', 20, 4, 'Easy', 1, 4),
('Nicoise Salad', 'A French salad with tuna, olives, and hard-boiled eggs', 25, 4, 'Medium', 2, 4),
('Caprese Salad', 'Fresh mozzarella, tomatoes, and basil drizzled with balsamic', 10, 4, 'Easy', 3, 4),
('Mango Lassi', 'Yogurt-based mango smoothie', 10, 2, 'Easy', 4, 5),
('Iced Matcha Latte', 'Green tea with milk served over ice', 5, 1, 'Easy', 6, 5),
('Hot Apple Cider', 'Spiced apple cider served warm', 15, 4, 'Easy', 11, 5),
('Hummus and Veggie Platter', 'Hummus served with fresh vegetables', 15, 4, 'Easy', 10, 6),
('Deviled Eggs', 'Hard-boiled eggs with a creamy filling', 20, 6, 'Easy', 5, 6),
('Avocado Toast', 'Toasted bread with smashed avocado and a poached egg', 15, 1, 'Easy', 19, 7),
('Smoothie Bowl', 'Blended fruits topped with granola and seeds', 10, 2, 'Easy', 8, 7),
('Garlic Mashed Potatoes', 'Creamy mashed potatoes with garlic', 25, 6, 'Easy', 14, 9),
('Grilled Asparagus', 'Asparagus spears grilled and drizzled with lemon', 15, 4, 'Easy', 12, 16),
('Minestrone', 'Italian vegetable soup with beans and pasta', 40, 6, 'Medium', 20, 11),
('Tom Yum', 'Spicy and sour Thai soup with shrimp', 30, 4, 'Medium', 17, 11),
('Croissants', 'Buttery and flaky French pastries', 180, 8, 'Hard', 13, 13),
('Apple Turnovers', 'Puff pastry filled with spiced apples', 40, 6, 'Medium', 15, 19);

-- Reviews for the 30 new recipes
INSERT INTO Review (RecipeID, UserID, ReviewDate, Rating) VALUES 
(21, 2, '2024-11-02', 4.5), 
(22, 3, '2024-11-03', 4.8), 
(23, 5, '2024-11-04', 4.2), 
(24, 6, '2024-11-05', 3.9), 
(25, 7, '2024-11-06', 5.0), 
(26, 8, '2024-11-07', 4.7), 
(27, 9, '2024-11-08', 3.5), 
(28, 10, '2024-11-09', 4.0), 
(29, 11, '2024-11-10', 4.6), 
(30, 12, '2024-11-11', 4.1), 
(31, 13, '2024-11-12', 4.3), 
(32, 14, '2024-11-13', 3.8), 
(33, 15, '2024-11-14', 5.0), 
(34, 16, '2024-11-15', 4.9), 
(35, 17, '2024-11-16', 4.4), 
(36, 18, '2024-11-17', 4.2), 
(37, 19, '2024-11-18', 4.8), 
(38, 20, '2024-11-19', 4.6), 
(39, 1, '2024-11-20', 4.0), 
(40, 2, '2024-11-21', 4.7), 
(41, 3, '2024-11-22', 3.9), 
(42, 4, '2024-11-23', 4.5), 
(43, 5, '2024-11-24', 4.0), 
(44, 6, '2024-11-25', 3.7), 
(45, 7, '2024-11-26', 4.3), 
(46, 8, '2024-11-27', 4.9), 
(47, 9, '2024-11-28', 4.8), 
(48, 10, '2024-11-29', 4.2), 
(49, 11, '2024-11-30', 4.5), 
(50, 12, '2024-12-01', 5.0);

-- Comments for the reviews
INSERT INTO Review_Comment (ReviewID, Comment) VALUES 
(21, 'Absolutely delicious! Perfectly balanced flavors.'), 
(22, 'Great recipe, easy to follow, and tastes amazing!'), 
(23, 'A bit salty for my taste but still good overall.'), 
(24, 'Could use a bit more seasoning, but very wholesome.'), 
(25, 'Best version of this dish I have tried! Highly recommended.'), 
(26, 'Amazing recipe! Everyone loved it.'), 
(27, 'A bit too bland, needs more spices.'), 
(28, 'Good, but the instructions were a bit unclear.'), 
(29, 'Fantastic recipe, came out perfectly!'), 
(30, 'Enjoyed it but took longer than expected.'), 
(31, 'Great for a quick meal, very tasty!'), 
(32, 'Slightly overcomplicated but worth the effort.'), 
(33, 'Absolutely perfect, a keeper!'), 
(34, 'Delicious and easy to prepare!'), 
(35, 'Tasted great but was a bit dry.'), 
(36, 'A hit with the whole family!'), 
(37, 'Fantastic recipe, will definitely make it again.'), 
(38, 'Nice flavors but a bit too rich for me.'), 
(39, 'Simple and delicious, great for weeknights!'), 
(40, 'Loved it, perfect seasoning and texture!'), 
(41, 'Good but could use more variety in ingredients.'), 
(42, 'Very satisfying, reminds me of home cooking!'), 
(43, 'Not bad, but needs better instructions.'), 
(44, 'A solid recipe but not very unique.'), 
(45, 'Perfect balance of flavors, a favorite!'), 
(46, 'Elegant and tasty, just like a restaurant dish.'), 
(47, 'Rich and flavorful, will make again.'), 
(48, 'Good but could use a bit more spice.'), 
(49, 'Very enjoyable and simple to prepare.'), 
(50, 'Perfect! Everyone asked for seconds.');

-- Bruschetta
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Preheat oven to 400°F.', 21),
(2, 'Brush sliced bread with olive oil and bake until toasted.', 21),
(3, 'Mix tomatoes, garlic, basil, and olive oil, then top the bread.', 21);

-- Stuffed Mushrooms
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Preheat oven to 375°F.', 22),
(2, 'Remove stems from mushrooms and set aside.', 22),
(3, 'Mix cream cheese, breadcrumbs, and seasoning.', 22),
(4, 'Fill mushrooms with the mixture and bake for 20 minutes.', 22);

-- Spring Rolls
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Prepare vegetables by slicing them thinly.', 23),
(2, 'Dip rice paper in water to soften.', 23),
(3, 'Place veggies in the center of rice paper and roll tightly.', 23),
(4, 'Serve with peanut dipping sauce.', 23);

-- Shepherd’s Pie
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Preheat oven to 400°F.', 24),
(2, 'Cook ground meat and vegetables in a skillet.', 24),
(3, 'Spread mashed potatoes over meat mixture in a baking dish.', 24),
(4, 'Bake for 30 minutes until golden brown.', 24);

-- Teriyaki Chicken
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Marinate chicken in teriyaki sauce for 15 minutes.', 25),
(2, 'Grill chicken until fully cooked.', 25),
(3, 'Brush with additional teriyaki sauce and serve.', 25);

-- Vegetarian Lasagna
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Preheat oven to 375°F.', 26),
(2, 'Layer lasagna noodles, ricotta, and vegetables in a baking dish.', 26),
(3, 'Top with marinara sauce and mozzarella.', 26),
(4, 'Bake for 45 minutes.', 26);

-- Beef Wellington
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Sear beef tenderloin on all sides.', 27),
(2, 'Spread mushroom duxelles over the tenderloin.', 27),
(3, 'Wrap beef in puff pastry and chill.', 27),
(4, 'Bake at 425°F for 40 minutes.', 27);

-- Eggplant Parmesan
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Slice eggplant and season with salt.', 28),
(2, 'Coat eggplant slices with breadcrumbs.', 28),
(3, 'Fry slices until golden and layer with marinara and mozzarella.', 28),
(4, 'Bake at 375°F for 25 minutes.', 28);

-- Pad Thai
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Cook rice noodles according to package instructions.', 29),
(2, 'Stir-fry shrimp, tofu, and vegetables.', 29),
(3, 'Mix noodles with tamarind sauce and toppings.', 29),
(4, 'Serve with lime wedges.', 29);

-- Tiramisu
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Dip ladyfingers in coffee.', 30),
(2, 'Layer mascarpone mixture and ladyfingers in a dish.', 30),
(3, 'Dust with cocoa powder and chill.', 30);

-- Pavlova
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Preheat oven to 250°F.', 31),
(2, 'Whisk egg whites with sugar to form stiff peaks.', 31),
(3, 'Bake meringue for 1 hour.', 31),
(4, 'Top with whipped cream and fruit.', 31);

-- Banoffee Pie
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Prepare crust and press into a pie dish.', 32),
(2, 'Layer bananas and toffee.', 32),
(3, 'Top with whipped cream and serve.', 32);

-- Creme Brulee
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Preheat oven to 325°F.', 33),
(2, 'Mix cream, sugar, and vanilla in a saucepan.', 33),
(3, 'Pour mixture into ramekins and bake in a water bath.', 33),
(4, 'Caramelize sugar on top with a torch.', 33);

-- Raspberry Sorbet
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Blend raspberries with sugar and lemon juice.', 34),
(2, 'Freeze mixture until firm.', 34),
(3, 'Serve chilled.', 34);

-- Quinoa Salad
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Cook quinoa and let cool.', 35),
(2, 'Mix with cucumbers, tomatoes, and feta.', 35),
(3, 'Toss with dressing and serve.', 35);

-- Nicoise Salad
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Prepare vegetables and tuna.', 36),
(2, 'Arrange ingredients on a plate.', 36),
(3, 'Drizzle with vinaigrette and serve.', 36);

-- Caprese Salad
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Slice tomatoes and mozzarella.', 37),
(2, 'Layer with basil and drizzle with balsamic.', 37),
(3, 'Serve chilled.', 37);

-- Mango Lassi
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Blend mango, yogurt, and sugar.', 38),
(2, 'Serve chilled.', 38);

-- Iced Matcha Latte
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Whisk matcha powder with hot water.', 39),
(2, 'Pour over ice and milk.', 39),
(3, 'Serve immediately.', 39);

-- Hot Apple Cider
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Heat apple cider with cinnamon and cloves in a saucepan.', 40),
(2, 'Simmer for 10 minutes.', 40),
(3, 'Strain and serve warm.', 40);

-- Hummus and Veggie Platter
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Prepare vegetables by washing and cutting into sticks.', 41),
(2, 'Arrange hummus in a bowl and place veggies around it.', 41),
(3, 'Serve as a platter.', 41);

-- Deviled Eggs
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Boil eggs, then peel and cut in half.', 42),
(2, 'Remove yolks and mash with mayonnaise and mustard.', 42),
(3, 'Fill egg whites with the yolk mixture.', 42),
(4, 'Garnish with paprika.', 42);

-- Avocado Toast
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Toast slices of bread.', 43),
(2, 'Mash avocado with lemon juice and spread on toast.', 43),
(3, 'Top with a poached egg.', 43);

-- Smoothie Bowl
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Blend frozen fruits with a splash of milk.', 44),
(2, 'Pour mixture into a bowl.', 44),
(3, 'Top with granola, seeds, and fresh fruit.', 44);

-- Garlic Mashed Potatoes
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Boil potatoes until soft.', 45),
(2, 'Mash potatoes with butter, garlic, and cream.', 45),
(3, 'Season with salt and serve warm.', 45);

-- Grilled Asparagus
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Trim asparagus and toss with olive oil.', 46),
(2, 'Grill for 5–7 minutes until tender.', 46),
(3, 'Drizzle with lemon juice and serve.', 46);

-- Minestrone
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Saute onions, carrots, and celery in a pot.', 47),
(2, 'Add broth, beans, pasta, and seasonings.', 47),
(3, 'Simmer until pasta is cooked.', 47),
(4, 'Serve warm with grated Parmesan.', 47);

-- Tom Yum
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Heat broth with lemongrass, lime leaves, and chili paste.', 48),
(2, 'Add shrimp, mushrooms, and fish sauce.', 48),
(3, 'Simmer until shrimp is cooked.', 48),
(4, 'Serve hot with lime wedges.', 48);

-- Croissants
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Prepare dough and chill overnight.', 49),
(2, 'Roll out dough and fold with butter layers.', 49),
(3, 'Cut and shape into croissants.', 49),
(4, 'Proof for 2 hours and bake at 375°F.', 49);

-- Apple Turnovers
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES
(1, 'Prepare puff pastry squares.', 50),
(2, 'Fill with spiced apple mixture and fold into triangles.', 50),
(3, 'Seal edges and bake at 400°F for 20 minutes.', 50);




-- Bruschetta
INSERT INTO Needs (RecipeID, IngredientID, Quantity) VALUES 
(21, 1, 3), 
(21, 77, 1), 
(21, 42, 5); 

-- Stuffed Mushrooms
INSERT INTO Needs (RecipeID, IngredientID, Quantity) VALUES
(22, 38, 2), 
(22, 82, 3), 
(22, 83, 5); 

-- Spring Rolls
INSERT INTO Needs (RecipeID, IngredientID, Quantity) VALUES
(23, 55, 1), 
(23, 85, 2);

-- Shepherd’s Pie
INSERT INTO Needs (RecipeID, IngredientID, Quantity) VALUES
(24, 2, 300), 
(24, 30, 1), 
(24, 37, 1);  

-- Teriyaki Chicken
INSERT INTO Needs (RecipeID, IngredientID, Quantity) VALUES
(25, 2, 300),  
(25, 87, 3);   

-- Vegetarian Lasagna
INSERT INTO Needs (RecipeID, IngredientID, Quantity) VALUES
(26, 69, 6),  
(26, 88, 3),  
(26, 92, 15), 
(26, 4, 2);   

-- Beef Wellington
INSERT INTO Needs (RecipeID, IngredientID, Quantity) VALUES
(27, 72, 800), 
(27, 56, 2),  
(27, 55, 3);  

-- Eggplant Parmesan
INSERT INTO Needs (RecipeID, IngredientID, Quantity) VALUES
(28, 90, 2), 
(28, 92, 1), 
(28, 91, 3); 

-- Pad Thai
INSERT INTO Needs (RecipeID, IngredientID, Quantity) VALUES
(29, 69, 8),  
(29, 93, 2),  
(29, 94, 1),  
(29, 95, 1);  

-- Tiramisu
INSERT INTO Needs (RecipeID, IngredientID, Quantity) VALUES
(30, 96, 6),  
(30, 97, 4),  
(30, 15, 1), 
(30, 27, 1); 

-- Pavlova
INSERT INTO Needs (RecipeID, IngredientID, Quantity) VALUES
(31, 98, 1),  
(31, 79, 3), 
(31, 48, 1);  

-- Banoffee Pie
INSERT INTO Needs (RecipeID, IngredientID, Quantity) VALUES
(32, 12, 1), 
(32, 78, 1), 
(32, 15, 2);  

-- Creme Brulee
INSERT INTO Needs (RecipeID, IngredientID, Quantity) VALUES
(33, 79, 2),  
(33, 7, 3); 

INSERT INTO Needs (RecipeID, IngredientID, Quantity) VALUES
(34, 11, 200),   
(34, 15, 100),  
(34, 34, 100),  
(35, 40, 200),   
(35, 64, 50),   
(35, 74, 1),     
(35, 18, 100),   
(36, 74, 1),     
(36, 19, 1),    
(36, 52, 100),  
(36, 22, 50),   
(37, 36, 1),     
(37, 5, 50),    
(37, 64, 20),   
(37, 19, 1),    
(38, 12, 200),   
(38, 13, 100),   
(38, 100, 5),   
(39, 79, 200),   
(39, 100, 10),   
(40, 10, 300),   
(40, 16, 100),   
(41, 101, 200), 
(41, 17, 10),  
(42, 76, 6),     
(42, 5, 50),    
(43, 74, 1),   
(43, 40, 100),   
(44, 12, 100),   
(44, 13, 50), 
(44, 8, 50),   
(45, 86, 500), 
(45, 76, 100),   
(45, 78, 50),    
(46, 103, 200),  
(46, 78, 50),    
(47, 43, 500),  
(47, 40, 100),   
(47, 77, 20),    
(48, 59, 100),   
(48, 39, 50),    
(49, 89, 1),    
(49, 75, 200),   
(50, 10, 200),  
(50, 89, 100);  

SET foreign_key_checks = 1; 
