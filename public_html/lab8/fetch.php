<?php
header("Content-Type: application/json");

require_once("config.php");

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $search = isset($_POST['search']) ? $_POST['search'] : '';

    $db = get_pdo_connection();

    try {
        if (!empty($search)) {
            $query = $db->prepare("SELECT * FROM Recipe WHERE RecipeName LIKE :term");
            $query->bindValue(":term", "%" . $search . "%", PDO::PARAM_STR);
        } else {
            $query = $db->prepare("SELECT * FROM Recipe");
        }
        
        $query->execute();
        $recipes = $query->fetchAll(PDO::FETCH_ASSOC);

        echo json_encode(['success' => true, 'data' => $recipes]);
    } catch (PDOException $exception) {
        echo json_encode(['success' => false, 'error' => $exception->getMessage()]);
    }
} else {
    echo json_encode(['success' => false, 'error' => 'Invalid request method']);
}
?>
