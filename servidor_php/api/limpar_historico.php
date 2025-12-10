<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: DELETE, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

if (!in_array($_SERVER['REQUEST_METHOD'], ['DELETE', 'POST'])) {
    http_response_code(405);
    echo json_encode(['erro' => 'Método não permitido']);
    exit();
}

try {
    $arquivo = __DIR__ . '/../db/conversoes.json';
    
    if (!file_exists($arquivo)) {
        http_response_code(200);
        echo json_encode([
            'sucesso' => true,
            'mensagem' => 'Nenhum histórico para limpar'
        ]);
        exit();
    }
    
    $conteudo = file_get_contents($arquivo);
    $conversoes = json_decode($conteudo, true) ?: [];
    $total_removido = count($conversoes);
    
    $resultado = file_put_contents(
        $arquivo,
        json_encode([], JSON_PRETTY_PRINT)
    );
    
    if ($resultado === false) {
        throw new Exception('Erro ao limpar arquivo');
    }
    
    http_response_code(200);
    echo json_encode([
        'sucesso' => true,
        'mensagem' => 'Histórico limpo com sucesso',
        'registros_removidos' => $total_removido
    ]);
    
} catch (Exception $e) {
    http_response_code(500);
    echo json_encode([
        'sucesso' => false,
        'erro' => $e->getMessage()
    ]);
}
?>