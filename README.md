# app-name

## Subindo o projeto com Docker

### 1) Pré-requisitos

- Docker Desktop instalado e em execução
- Docker Compose habilitado (comando `docker compose`)

### 2) Build da imagem e subida do container

Na raiz do projeto, execute:

```bash
docker compose up -d --build
```

### 3) Acessar o container

```bash
docker compose exec app bash
```

### 4) Criar o projeto Rails dentro do container

Se ainda nao existir app Rails criado na pasta:

```bash
rails new . --database=postgresql --api --force
```

### 5) Instalar gems (se necessario)

```bash
bundle install
```

### 6) Iniciar o servidor Rails

Ainda dentro do container:

```bash
bin/rails server -b 0.0.0.0 -p 3000
```

Se quiser expor a porta no host, adicione no `docker-compose.yml`:

```yaml
ports:
  - "3000:3000"
```

### 7) Comandos uteis

- Parar containers:
  - `docker compose down`
- Ver logs:
  - `docker compose logs -f app`