<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    http_response_code(405);
    echo json_encode(['erro' => 'Método não permitido']);
    exit();
}

try {
    $arquivo = __DIR__ . '/../db/conversoes.json';
    
    if (!file_exists(filename: $arquivo)) {
        http_response_code(200);
        echo json_encode([
            'sucesso' => true,
            'conversoes' => [],
            'total' => 0
        ]);
        exit();
    }
    
    $conteudo = file_get_contents($arquivo);
    $conversoes = json_decode($conteudo, true);
    
    if ($conversoes === null && json_last_error() !== JSON_ERROR_NONE) {
        throw new Exception('Erro ao ler arquivo JSON: ' . json_last_error_msg());
    }
    
    $conversoes = $conversoes ?: [];
    
    $limite = isset($_GET['limite']) ? (int)$_GET['limite'] : 50;
    $conversoes = array_slice($conversoes, 0, $limite);
    
    http_response_code(200);
    echo json_encode([
        'sucesso' => true,
        'conversoes' => $conversoes,
        'total' => count($conversoes)
    ]);
    
} catch (Exception $e) {
    http_response_code(500);
    echo json_encode([
        'sucesso' => false,
        'erro' => $e->getMessage()
    ]);
}
?>