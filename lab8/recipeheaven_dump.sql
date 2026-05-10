SET foreign_key_checks = 0;

-- Drop existing tables if they exist
DROP TABLE IF EXISTS Recipe;
DROP TABLE IF EXISTS Ingredient;
DROP TABLE IF EXISTS Category;
DROP TABLE IF EXISTS User;
DROP TABLE IF EXISTS Review;
DROP TABLE IF EXISTS Step;
DROP TABLE IF EXISTS Needs;
DROP TABLE IF EXISTS Review_Comment;

-- Create tables
--Recipe table by Hanah Rocha
CREATE TABLE Recipe (
    RecipeID INT AUTO_INCREMENT,
    RecipeName VARCHAR(100),
    Description TEXT,
    CookTime INT,
    Servings INT,
    Difficulty VARCHAR(50),
    UserID INT,
    CategoryID INT,
    PRIMARY KEY (RecipeID),
    FOREIGN KEY (UserID) REFERENCES User(UserID),
    FOREIGN KEY (CategoryID) REFERENCES Category(CategoryID)
);

--Ingredient table by Hanah Rocha
CREATE TABLE Ingredient (
    IngredientID INT AUTO_INCREMENT,
    IngredientName VARCHAR(100),
    Unit VARCHAR(50),
    Type VARCHAR(50),
    PRIMARY KEY (IngredientID)
);

--Category table by Vanessa Figueroa
CREATE TABLE Category (
   CategoryID INT AUTO_INCREMENT,
   CategoryName VARCHAR(255) Not NULL,
   PRIMARY KEY (CategoryID)

);

--User table by Vanessa Figueroa
CREATE TABLE User (
   UserID INT AUTO_INCREMENT,
   Username VARCHAR(255) NOT NULL,
   Email VARCHAR(255) NOT NULL,
   Password VARCHAR(255) NOT NULL,
    PRIMARY KEY (UserID)
);

--Review table by Vo Hong Vy Le
CREATE TABLE Review (
    ReviewID INT AUTO_INCREMENT,
    RecipeID INT,
    UserID INT,
    ReviewDate DATE,
    Rating DECIMAL( 2 , 1 ),
    CONSTRAINT check_rating CHECK(Rating >= 0 AND Rating <= 5),
    PRIMARY KEY (ReviewID),
    FOREIGN KEY (UserID) REFERENCES User(UserID)
);

--Review_Comment table by Vo Hong Vy Le
CREATE TABLE Review_Comment (
    ReviewID INT AUTO_INCREMENT,
    Comment VARCHAR(255) NOT NULL,
    PRIMARY KEY (Comment),
    FOREIGN KEY (ReviewID) REFERENCES Review(ReviewID)
);

--Step table by Areli Gonzalez
CREATE TABLE Step (
    StepID INT AUTO_INCREMENT,
    StepNumber INT NOT NULL,
    Instruction TEXT NOT NULL,
    RecipeID INT,
    PRIMARY KEY (StepID),
    FOREIGN KEY (RecipeID) REFERENCES Recipe(RecipeID)
);

--Needs table by Areli Gonzalez
CREATE TABLE Needs (
    RecipeID INT,
    IngredientID INT,
    Quantity DECIMAL(10, 2),
    PRIMARY KEY (RecipeID, IngredientID),
    FOREIGN KEY (RecipeID) REFERENCES Recipe(RecipeID),
    FOREIGN KEY (IngredientID) REFERENCES Ingredient(IngredientID)
);
SET foreign_key_checks = 1;
