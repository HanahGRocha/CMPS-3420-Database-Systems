<?php
require_once("main.php");
?>
    <h2>SQL SELECT Recipe ID and Recipe Name</h2>
    <form action="<?= $_SERVER['PHP_SELF']?>" method="GET">
        <label>Recipe ID search: <input type="number" name="search_id"></label><br>
        <label>Recipe Name search: <input type="text" name="search_data"></label><br>
        <input type="submit" name="search"><br>
    </form>
<?php
if (isset($_GET["search"])) {
    // If this block of code is executing, either we submitted the form and
    // caused a request-response loop to submit the data to the server, or
    // we followed a URL that included the query string parameters.
    $db = get_pdo_connection();
    $query = false;

    // Option 1: entered an id in the field, so search for it.
    if (!empty($_GET["search_id"])) {
        echo "searching by Recipe ID...<br>";
        $query = $db->prepare("select * from Recipe where RecipeID = :id");
        $query->bindParam(":id", $_GET["search_id"], PDO::PARAM_INT);
    }
    // Option 2: entered text data in the field, so search for it
    else if (!empty($_GET["search_data"])) {
        echo "searching by Recipe Name...<br>";
        $query = $db->prepare("select * from Recipe where RecipeName like :data");
        $query->bindValue(":data", "%" . $_GET["search_data"] . "%", PDO::PARAM_STR);
    }
    // Option 3: entered nothing in the field, so retrieve all.
    else {
        echo "Retrieving all Recipes...";
        $query = $db->prepare("select * from Recipe");
    }
    // One of the three options above should have changed $query from
    // a boolean (false) to a PDOStatement. If so, the query can be
    // executed. 
    if ($query) {
        if ($query->execute()) {
            $rows = $query->fetchAll(PDO::FETCH_ASSOC);
            echo makeTable($rows);
        }
        else {
            echo "Error executing select query:<br>";
            print_r($query->errorInfo());
        }
    }
    // If $query is still false, then the problem probably comes from
    // one of the $db->prepare() calls. This can happen if the SQL 
    // syntax is incorrect (bad table/column name, syntax error, etc.)
    else {
        echo "Error executing select query:<br>";
        print_r($db->errorInfo());
    }
}
?>
</body>
</html>
