SET foreign_key_checks = 0; 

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
(3, 'Bake in the oven for 30 minutes.', 3),
(1, 'Cook chicken pieces in a pan until browned.', 4),
(2, 'Prepare the creamy butter sauce by combining butter, cream, and spices.', 4),
(3, 'Add the cooked chicken to the sauce and simmer.' , 4),
(4, 'Serve the butter chicken with rice or naan.' , 4),
(1, 'Layer fresh berries in a glass.', 5),
(2, 'Add a layer of yogurt.', 5),
(3, 'Top with granola.', 5),
(4, 'Repeat the layers as desired and serve chilled.', 5);


-- Insert data into Step table by Areli Gonzalez
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES 
(1, 'Prepare the dressing and chop mixed fruits for the Fruit Smoothie.', 6), 
(2, 'Blend the fruits until smooth.', 6), 
(1, 'Cook the rice and heat olive oil in a pan.', 7), 
(2, 'Add the vegetables and stir-fry for 5 minutes.', 7), 
(1, 'Mix flour, sugar, and eggs for the Pancakes.', 8), 
(2, 'Cook until golden brown on both sides.', 8), 
(1, 'Butter the bread, place cheese, and grill.', 9), 
(1, 'Mix butter, sugars, and chocolate chips for Chocolate Chip Cookies.',10);

-- Insert data into Step table by Vo Hong Vy Le
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES 
(1, 'Cook beef and prepare taco fillings.', 11),
(2, 'Fill taco shells with beef, lettuce, and cheese.', 11),
(1, 'Preheat oven and prepare cake mixture.', 12), 
(2, 'Bake the cake and prepare glaze.', 12),  
(1, 'Grill bacon, Chop the romaine lettuce and prepare croutons', 13),
(2, 'Assemble salad with lettuce, croutons, and dressing.', 13), 
(1, 'Cook chicken and prepare curry base.', 14), 
(2, 'Simmer curry and serve with rice.', 14), 
(1, 'Prepare bread and egg mixture.', 15), 
(2, 'Cook French toast and serve with syrup.', 15); 

-- Insert data into Step table by Vanessa Figueroa
INSERT INTO Step (StepNumber, Instruction, RecipeID) VALUES 
(1, 'Cook pasta in salted boiling water until al dente.', 16), 
(2, 'Blend basil, garlic, pine nuts, parmesan, and olive oil to make pesto sauce.', 16), 
(3, 'Toss the pasta in the pesto sauce and serve.', 16), 
(1, 'Cook pasta according to package instructions.', 17), 
(2, 'Grill chicken breast and slice into strips.', 17), 
(3, 'Prepare the Alfredo sauce by melting butter, adding cream, and stirring in parmesan cheese.', 17), 
(4, 'Combine pasta, grilled chicken, and Alfredo sauce. Serve immediately.', 17), 
(1, 'Peel and slice apples, then place them in a baking dish.', 18), 
(2, 'Mix oats, flour, butter, sugar, and cinnamon to create the crumble topping.', 18), 
(3, 'Spread the crumble topping over the apples and bake for 40 minutes.', 18), 
(1, 'Chop cucumber, tomatoes, and olives.', 19), 
(2, 'Combine chopped vegetables with feta cheese in a bowl.', 19),
(3, 'Drizzle olive oil and lemon juice over the salad and toss.', 19), 
(1, 'Preheat oven to 375°F (190°C).', 20), 
(2, 'Spread garlic butter mixture on slices of bread.', 20), 
(3, 'Toast the bread in the oven for 10 minutes until golden and crispy.', 20);

SET foreign_key_checks = 1; 

