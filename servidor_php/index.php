<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Servidor PHP - Conversor de Câmbio</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
        }
        h1 {
            color: #667eea;
            margin-bottom: 10px;
            text-align: center;
        }
        .subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 30px;
        }
        .status {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 15px;
            background: #e8f5e9;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        .status-icon {
            width: 30px;
            height: 30px;
            background: #4caf50;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
        }
        .endpoints {
            margin-top: 30px;
        }
        .endpoint {
            background: #f5f5f5;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 15px;
            border-left: 4px solid #667eea;
        }
        .endpoint-method {
            display: inline-block;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: bold;
            margin-right: 10px;
        }
        .post { background: #4caf50; color: white; }
        .get { background: #2196f3; color: white; }
        .delete { background: #f44336; color: white; }
        .endpoint-url {
            font-family: 'Courier New', monospace;
            color: #333;
            font-weight: bold;
        }
        .endpoint-desc {
            margin-top: 8px;
            color: #666;
            font-size: 14px;
        }
        .test-section {
            margin-top: 30px;
            padding: 20px;
            background: #fff3e0;
            border-radius: 8px;
        }
        .test-btn {
            background: #667eea;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            margin: 5px;
            font-size: 14px;
        }
        .test-btn:hover {
            background: #5568d3;
        }
        .result {
            margin-top: 15px;
            padding: 15px;
            background: white;
            border-radius: 5px;
            font-family: 'Courier New', monospace;
            font-size: 12px;
            max-height: 300px;
            overflow-y: auto;
            white-space: pre-wrap;
        }
        .footer {
            text-align: center;
            margin-top: 30px;
            color: #666;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🚀 Servidor PHP Local</h1>
        <p class="subtitle">API REST - Conversor de Câmbio</p>
        
        <div class="status">
            <div class="status-icon">✓</div>
            <div>
                <strong>Servidor Ativo</strong><br>
                <small>Rodando em: <?php echo $_SERVER['HTTP_HOST']; ?></small>
            </div>
        </div>

        <div class="endpoints">
            <h2 style="color: #333; margin-bottom: 15px;">📡 Endpoints Disponíveis</h2>
            
            <div class="endpoint">
                <span class="endpoint-method post">POST</span>
                <span class="endpoint-url">/api/salvar_conversao.php</span>
                <div class="endpoint-desc">Salva uma nova conversão no histórico</div>
            </div>
            
            <div class="endpoint">
                <span class="endpoint-method get">GET</span>
                <span class="endpoint-url">/api/listar_historico.php</span>
                <div class="endpoint-desc">Lista todas as conversões salvas</div>
            </div>
            
            <div class="endpoint">
                <span class="endpoint-method delete">DELETE/POST</span>
                <span class="endpoint-url">/api/limpar_historico.php</span>
                <div class="endpoint-desc">Limpa todo o histórico de conversões</div>
            </div>
        </div>

        <div class="test-section">
            <h3 style="margin-bottom: 15px;">🧪 Testar API</h3>
            <button class="test-btn" onclick="testarListar()">📋 Listar Histórico</button>
            <button class="test-btn" onclick="testarSalvar()">💾 Salvar Teste</button>
            <button class="test-btn" onclick="testarLimpar()">🗑️ Limpar Histórico</button>
            <div id="resultado" class="result" style="display: none;"></div>
        </div>

        <div class="footer">
            <p><strong>Conversor de Câmbio</strong> - Trabalho conversao de cambio</p>
            <p></p>
        </div>
    </div>

    <script>
        function mostrarResultado(titulo, dados) {
            const resultado = document.getElementById('resultado');
            resultado.style.display = 'block';
            resultado.innerHTML = `<strong>${titulo}</strong>\n\n${JSON.stringify(dados, null, 2)}`;
        }

        async function testarListar() {
            try {
                const response = await fetch('/api/listar_historico.php');
                const data = await response.json();
                mostrarResultado('✅ Listar Histórico', data);
            } catch (error) {
                mostrarResultado('❌ Erro', { erro: error.message });
            }
        }

        async function testarSalvar() {
            try {
                const conversaoTeste = {
                    moedaOrigem: 'BRL',
                    moedaDestino: 'USD',
                    valorOrigem: 100,
                    valorDestino: 18.18,
                    taxa: 5.50,
                    data: new Date().toISOString()
                };
                
                const response = await fetch('/api/salvar_conversao.php', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify(conversaoTeste)
                });
                
                const data = await response.json();
                mostrarResultado('✅ Salvar Conversão', data);
            } catch (error) {
                mostrarResultado('❌ Erro', { erro: error.message });
            }
        }

        async function testarLimpar() {
            if (!confirm('Deseja realmente limpar todo o histórico?')) return;
            
            try {
                const response = await fetch('/api/limpar_historico.php', {
                    method: 'DELETE'
                });
                
                const data = await response.json();
                mostrarResultado('✅ Limpar Histórico', data);
            } catch (error) {
                mostrarResultado('❌ Erro', { erro: error.message });
            }
        }
    </script>
</body>
</html>