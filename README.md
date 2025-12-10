Aplicativo Flutter para conversão de moedas em tempo real com persistência local e na nuvem.

Tecnologias
Flutter - Framework mobile/web;
Provider - Gerenciamento de estado;
Firebase/Firestore - Banco NoSQL na nuvem;
PHP - Servidor local (API REST);
API Externa - Cotações de câmbio em tempo real;


 Funcionalidades
Conversão entre múltiplas moedas;
Taxas de câmbio atualizadas;
Histórico de conversões (local e nuvem);
Interface responsiva com splashscreen;
Testes unitários, de widget e integração;


Como Executar
1. Configurar Firebase
   
cp firebase_config.exemplo.dart lib/firebase_config.dart

Edite lib/firebase_config.dart com suas credenciais do Firebase Console.

2. Instalar Dependências
bashflutter pub get

3. Iniciar Servidor PHP
bashcd servidor_php
php -S localhost:8000

4. Executar o App
bashflutter run -d chrome

