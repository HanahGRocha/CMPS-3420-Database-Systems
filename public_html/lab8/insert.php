<?php
require_once("config.php");
$insertMsg = "";
// Handle any inserts/updates/deletes before outputting any HTML.
// This way, the inserted data will already be in the database 
// by the time the rest of the page content has loaded.
if (isset($_POST["insert"]) 
    && !empty($_POST["RecipeName"]) 
    && !empty($_POST["Description"]) 
    && isset($_POST["CookTime"])
    && isset($_POST["Servings"])
    && !empty($_POST["Difficulty"])
    && isset($_POST["UserID"])
    && isset($_POST["CategoryID"])
    ) {
    
    $RecipeName = htmlspecialchars($_POST["RecipeName"]);
    $Description = htmlspecialchars($_POST["Description"]);
    $CookTime = (int)$_POST["CookTime"];
    $Servings = (int)$_POST["Servings"];
    $Difficulty = htmlspecialchars($_POST["Difficulty"]);
    $UserID = (int)$_POST["UserID"];
    $CategoryID = (int)$_POST["CategoryID"];

    $db = get_pdo_connection();

    $query = $db->prepare("insert into Recipe (RecipeName,Description,CookTime, Servings, Difficulty, UserID, CategoryID) values (?, ?, ?, ?, ?, ?, ?)");
    $query->bindParam(1, $RecipeName, PDO::PARAM_STR);
    $query->bindParam(2, $Description, PDO::PARAM_STR);
    $query->bindParam(3, $CookTime, PDO::PARAM_INT);
    $query->bindParam(4, $Servings, PDO::PARAM_INT);
    $query->bindParam(5, $Difficulty, PDO::PARAM_STR);
    $query->bindParam(6, $UserID, PDO::PARAM_INT);
    $query->bindParam(7, $CategoryID, PDO::PARAM_INT);
    
    
    if (!$query->execute()) {    
        $insertMsg =  "Error executing insert query:<br>" . print_r($query->errorInfo(), true);
    }
    else {
        $insertMsg = "Inserted " . $query->rowCount() . " rows";
    }
    unset($_POST["insert"]);
}

require_once("main.php");
?>
    <h2>SQL INSERT Recipe Form</h2>
<?php
if (!empty($insertMsg)) {
    echo "$insertMsg<br>";
    $insertMsg = "";
}
?>
    <form action="<?= $_SERVER['PHP_SELF'] ?>" method="POST">
        <label>Recipe Name: <input type="text" name="RecipeName" required></label><br>
        <label>Description: <textarea name="Description" required></textarea></label><br>
        <label>Cook Time (minutes): <input type="number" name="CookTime" required></label><br>
        <label>Servings: <input type="number" name="Servings" required></label><br>
        <label>Difficulty: <input type="text" name="Difficulty" required></label><br>
        <label>User ID: <input type="number" name="UserID" required></label><br>
        <label>Category ID: <input type="number" name="CategoryID" required></label><br>
        
        <input type="submit" name="insert" value="Insert Recipe">
    </form>
</body>
</html>
