<?php
require_once("config.php");
$updateMsg = ""; 

//TO DO 1
if (isset($_POST["update"]) 
    && isset($_POST["RecipeID"]) 
    && !empty($_POST["RecipeID"]) 
    && !empty($_POST["RecipeName"]) 
    && !empty($_POST["Description"]) 
    && isset($_POST["CookTime"])
    && isset($_POST["Servings"])
    && !empty($_POST["Difficulty"])
    && isset($_POST["UserID"])
    && isset($_POST["CategoryID"])
) {

    $RecipeID = (int)$_POST["RecipeID"];
    $RecipeName = htmlspecialchars($_POST["RecipeName"]);
    $Description = htmlspecialchars($_POST["Description"]);
    $CookTime = (int)$_POST["CookTime"];
    $Servings = (int)$_POST["Servings"];
    $Difficulty = htmlspecialchars($_POST["Difficulty"]);
    $UserID = (int)$_POST["UserID"];
    $CategoryID = (int)$_POST["CategoryID"];

    $db = get_pdo_connection();
    
    $query = $db->prepare("update Recipe set RecipeName = ?, Description = ?,  
                           CookTime = ?, Servings = ?, Difficulty = ?, 
                           UserID = ?, CategoryID = ? where RecipeID = ?");
    $query->bindParam(1, $RecipeName, PDO::PARAM_STR);
    $query->bindParam(2, $Description, PDO::PARAM_STR);
    $query->bindParam(3, $CookTime, PDO::PARAM_INT);
    $query->bindParam(4, $Servings, PDO::PARAM_INT);
    $query->bindParam(5, $Difficulty, PDO::PARAM_STR);
    $query->bindParam(6, $UserID, PDO::PARAM_INT);
    $query->bindParam(7, $CategoryID, PDO::PARAM_INT);
    $query->bindParam(8, $RecipeID, PDO::PARAM_INT);
    
    if (!$query->execute()) {    
        $updateMsg =  "Error executing update query:<br>" . print_r($query->errorInfo(), true);
    }
    else {
        $updateMsg = "Updated " . $query->rowCount() . " rows";
    }
    unset($_POST["update"]);
}

   
// END TODO1

require_once("main.php");
?>
    <h2>SQL UPDATE using Recipe Form</h2>
<?php
if (!empty($updateMsg)) {
    echo "$updateMsg<br>";
    $updateMsg = "";
}
?>
    <!-- TODO2: build a form to update data -->
    <form action="<?= $_SERVER['PHP_SELF'] ?>" method="POST">
        <label>Recipe ID (for update) <input type= "number" name= "RecipeID" required></label><br>
        <label>Recipe Name: <input type="text" name="RecipeName" required></label><br>
        <label>Description: <textarea name="Description" required></textarea></label><br>
        <label>Cook Time (minutes): <input type="number" name="CookTime" required></label><br>
        <label>Servings: <input type="number" name="Servings" required></label><br>
        <label>Difficulty: <input type="text" name="Difficulty" required></label><br>
        <label>User ID: <input type="number" name="UserID" required></label><br>
        <label>Category ID: <input type="number" name="CategoryID" required></label><br>
        
        <input type="submit" name="update" value="Update Recipe">
    
<!-- END TODO2 -->
</form>
</body>
</html>
