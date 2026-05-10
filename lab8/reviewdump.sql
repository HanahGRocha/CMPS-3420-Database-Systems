SET foreign_key_checks = 0; 

-- Insert data into Review table by Hanah Rocha
INSERT INTO Review (RecipeID, UserID, ReviewDate, Rating) VALUES
(1, 1, '2024-10-15', 4.5),
(2, 2, '2024-10-16', 5.0),
(3, 3, '2024-10-17', 3.5),
(4, 4, '2024-10-17', 4.5),
(5, 5, '2024-10-17', 3.5);

-- Insert data into Review table by Areli Gonzalez 
INSERT INTO Review (RecipeID, UserID, ReviewDate, Rating) VALUES 
(6,16, '2024-10-18', 4.0), 
(7,17, '2024-10-19', 4.8), 
(8,18, '2024-10-20', 5.0), 
(9,19, '2024-10-21', 4.2), 
(10 ,20, '2024-10-22', 4.7);

-- Insert data into Review table by Vo Hong Vy Le
INSERT INTO Review (RecipeID, UserID, ReviewDate, Rating) VALUES  
(11 , 6, '2024-10-23', 4.3),  
(12, 7, '2024-10-24', 3.9),  
(13, 4, '2024-10-25', 5.0), 
(14, 8, '2024-10-26', 4.1),  
(15, 9, '2024-10-27', 4.6);

-- Insert data into Review table by Vanessa Figueroa
INSERT INTO Review (RecipeID, UserID, ReviewDate, Rating) VALUES 
(16,11, '2024-10-28', 3.8), 
(17,12, '2024-10-29', 4.5), 
(18,13, '2024-10-30', 4.0), 
(19,14, '2024-10-31', 4.9), 
(20,15, '2024-11-01', 4.3);

SET foreign_key_checks = 1; 
