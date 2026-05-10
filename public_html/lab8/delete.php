<?php
require_once("config.php");
$deleteMsg = "";

//To do 1

if (isset($_POST["delete"]) 
     && isset($_POST["RecipeID"]) 
     && !empty($_POST["RecipeID"])
){ 
    $RecipeID = (int)$_POST["RecipeID"];

    $db = get_pdo_connection();
    
    
    $query = $db->prepare("delete from Recipe where RecipeID = ?");
    $query->bindParam(1, $RecipeID, PDO::PARAM_INT);

    if (!$query->execute()) {    
        $deleteMsg =  "Error executing delete:<br>" . print_r($query->errorInfo(), true);
    }
    else {
        $deleteMsg = "Deleted " . $query->rowCount() . " rows";
    }
    unset($_POST["delete"]);
}
// END TODO1
require_once("main.php");
?>
    <h2>SQL DELETE using Recipe ID</h2>
<?php
if (!empty($deleteMsg)) {
    echo "$deleteMsg<br>";
    $deleteMsg = "";
}
?>

    <!-- TODO2: build a form to delete data -->
    
    <form action="<?= $_SERVER['PHP_SELF'] ?>" method="POST">
        <label>Recipe ID: <input type="number" name="RecipeID" required></label><br>
        <input type="submit" name="delete" value="Delete Recipe">

</form>
    <!-- END TODO2 -->
</body>
</html>
