# Notificação App - Flutter + API

Este projeto é uma aplicação de envio e monitoramento de notificações.  
O frontend é feito em **Flutter**, consumindo uma **API** que fornece endpoints para envio e consulta de status de mensagens.  
A arquitetura segue **Clean Architecture / DDD**, com separação de responsabilidades entre apresentação, domínio, dados e core, e uso de cubits para gerenciamento de estado no Flutter.

---

## ⚙️ Como Executar

### 1. Backend API (via Docker)
1. Certifique-se de que o Docker está instalado.
2. No diretório da API, construa a imagem:
```bash
docker-compose build
```
3. Rode o container:
```bash
docker-compose up
```
4. A API estará disponível em `http://<IP_MAQUINA>:8080/api`
   - Para emulador Android use `10.0.2.2`
   - Para dispositivo físico use o IP da máquina (`192.168.x.x`)

### 2. Flutter App
1. Instale as dependências:
```bash
flutter pub get
```
2. Configure o `ApiClient` no arquivo `di/service_locator.dart` apontando para a API:
```dart
sl.registerLazySingleton(
  () => ApiClient(baseUrl: 'http://10.0.2.2:8080/api'), // ou IP da máquina
);
```
3. Execute o app:
```bash
flutter run
```
4. Na tela do app:
   - Insira a mensagem e destinatário
   - Clique em **Enviar Notificação**
   - A lista exibirá o status inicial **AGUARDANDO PROCESSAMENTO** e atualizará automaticamente via polling quando o status mudar.

---

## 🏗️ Arquitetura

- **Frontend (Flutter)**
  - Apresentação: telas e cubits (estado)
  - Domínio: entidades, casos de uso, interfaces de repositórios
  - Dados: implementação dos repositórios e comunicação com API
  - Core: client HTTP e injeção de dependências

- **Backend**
  - Endpoints para envio de notificações e consulta de status
  - Armazenamento em memória (para teste)
  - Retorno de status para o frontend

---

