<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    echo json_encode(['erro' => 'Método não permitido']);
    exit();
}

try {
    $json = file_get_contents('php://input');
    $conversao = json_decode($json, true);
    
    if (!$conversao || !isset($conversao['moedaOrigem'])) {
        throw new Exception('Dados inválidos');
    }
    
    $arquivo = __DIR__ . '/../db/conversoes.json';
    
    $dir = dirname($arquivo);
    if (!is_dir($dir)) {
        mkdir($dir, 0777, true);
    }
    
    $conversoes = [];
    if (file_exists($arquivo)) {
        $conteudo = file_get_contents($arquivo);
        $conversoes = json_decode($conteudo, true) ?: [];
    }
    
    $conversao['id'] = count($conversoes) + 1;
    $conversao['created_at'] = date('Y-m-d H:i:s');
    
    array_unshift($conversoes, $conversao); // Adiciona no início
    
    $conversoes = array_slice($conversoes, 0, 100);
    
    $resultado = file_put_contents(
        $arquivo,
        json_encode($conversoes, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE)
    );
    
    if ($resultado === false) {
        throw new Exception('Erro ao salvar arquivo');
    }
    
    http_response_code(201);
    echo json_encode([
        'sucesso' => true,
        'mensagem' => 'Conversão salva com sucesso',
        'id' => $conversao['id'],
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