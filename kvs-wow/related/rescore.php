<?php

function connectToMysqlPdo()
{
    $config = require __DIR__ . '/config.php';

    $dsn = 'mysql:host=' . $config['hostname'] . ';dbname=' . $config['database'] . ';charset=utf8mb4';

    $pdo = new PDO($dsn, $config['username'], $config['password']);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    return $pdo;
}


$pdo = connectToMysqlPdo();

$lines = file('score_categories.txt');

if (file_exists('rescore_categories.txt')) {
    unlink('rescore_categories.txt');
}

foreach ($lines as $line) {
    $exp = explode('|', trim($line));

    $id = $exp[0];
    $score = $exp[2];

    // select category name by id from db
    $stmt = $pdo->prepare("SELECT dir FROM ktvs_categories WHERE category_id = :id limit 1");
    $stmt->execute(['id' => $id]);
    $category = $stmt->fetch(PDO::FETCH_ASSOC);

    $categoryName = $category['dir'];


    if (!$categoryName) {
        echo "Category not found for id: $id\n";
        continue;
    }
    file_put_contents('rescore_categories.txt', $categoryName . '|' . $score . "\n", FILE_APPEND);
    //break;
}