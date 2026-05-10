<?php
require_once("config.php");

// Check if RecipeID is provided
if (!isset($_GET['id']) || empty($_GET['id'])) {
    echo "Recipe ID is missing.";
    exit;
}

$recipeID = $_GET['id'];

// Connect to the database
$db = get_pdo_connection();

try {
    // Fetch recipe details including category name
    $recipeQuery = $db->prepare("
        SELECT r.RecipeName, r.Description, r.CookTime, r.Servings, r.Difficulty, c.CategoryName
        FROM Recipe r
        LEFT JOIN Category c ON r.CategoryID = c.CategoryID
        WHERE r.RecipeID = :recipeID
    ");
    $recipeQuery->bindParam(":recipeID", $recipeID, PDO::PARAM_INT);
    $recipeQuery->execute();
    $recipe = $recipeQuery->fetch(PDO::FETCH_ASSOC);

    if (!$recipe) {
        echo "Recipe not found.";
        exit;
    }

    // Fetch ingredients
    $ingredientQuery = $db->prepare("
        SELECT i.IngredientName, n.Quantity, i.Unit
        FROM Needs n
        INNER JOIN Ingredient i ON n.IngredientID = i.IngredientID
        WHERE n.RecipeID = :recipeID
    ");
    $ingredientQuery->bindParam(":recipeID", $recipeID, PDO::PARAM_INT);
    $ingredientQuery->execute();
    $ingredients = $ingredientQuery->fetchAll(PDO::FETCH_ASSOC);


    // Fetch steps
    $stepQuery = $db->prepare("
        SELECT StepNumber, Instruction
        FROM Step
        WHERE RecipeID = :recipeID
        ORDER BY StepNumber
    ");
    $stepQuery->bindParam(":recipeID", $recipeID, PDO::PARAM_INT);
    $stepQuery->execute();
    $steps = $stepQuery->fetchAll(PDO::FETCH_ASSOC);

    // Fetch reviews
    $reviewQuery = $db->prepare("
        SELECT u.Username, r.Rating, rc.Comment, r.ReviewDate
        FROM Review r
        LEFT JOIN User u ON r.UserID = u.UserID
        LEFT JOIN Review_Comment rc ON r.ReviewID = rc.ReviewID
        WHERE r.RecipeID = :recipeID
    ");
    $reviewQuery->bindParam(":recipeID", $recipeID, PDO::PARAM_INT);
    $reviewQuery->execute();
    $reviews = $reviewQuery->fetchAll(PDO::FETCH_ASSOC);

} catch (PDOException $exception) {
    echo "Error fetching recipe details: " . $exception->getMessage();
    exit;
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Recipe Details</title>
</head>
<body>
    <h1><?php echo htmlspecialchars($recipe['RecipeName']); ?></h1>
    <p><strong>Description:</strong> <?php echo nl2br(htmlspecialchars($recipe['Description'])); ?></p>
    <p><strong>Cook Time:</strong> <?php echo htmlspecialchars($recipe['CookTime']); ?> minutes</p>
    <p><strong>Servings:</strong> <?php echo htmlspecialchars($recipe['Servings']); ?></p>
    <p><strong>Difficulty:</strong> <?php echo htmlspecialchars($recipe['Difficulty']); ?></p>
    <p><strong>Category:</strong> <?php echo htmlspecialchars($recipe['CategoryName'] ?? 'N/A'); ?></p>

    <h2>Ingredients</h2>
    <ul>
        <?php foreach ($ingredients as $ingredient): ?>
            <li>
                <?php echo htmlspecialchars($ingredient['IngredientName']); ?>:
                <?php echo htmlspecialchars($ingredient['Quantity']); ?>
                <?php echo htmlspecialchars($ingredient['Unit']); ?>
            </li>
        <?php endforeach; ?>
    </ul>

    <h2>Steps</h2>
    <ol>
        <?php foreach ($steps as $step): ?>
            <li><?php echo nl2br(htmlspecialchars($step['Instruction'])); ?></li>
        <?php endforeach; ?>
    </ol>

    <h2>Reviews</h2>
    <?php if (count($reviews) > 0): ?>
        <ul>
            <?php foreach ($reviews as $review): ?>
                <li>
                    <strong><?php echo htmlspecialchars($review['Username']); ?></strong> 
                    (<?php echo htmlspecialchars($review['ReviewDate']); ?>): 
                    <em><?php echo htmlspecialchars($review['Rating']); ?>/5</em><br>
                    <?php echo nl2br(htmlspecialchars($review['Comment'] ?? 'No comment provided.')); ?>
                </li>
            <?php endforeach; ?>
        </ul>
    <?php else: ?>
        <p>No reviews yet.</p>
    <?php endif; ?>

    <a href="fetch.html">Back to Search</a>
</body>
</html>
