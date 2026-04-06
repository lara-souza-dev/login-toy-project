# Toy Project - Tela de Login e Cadastro

## DESCRIÇÃO
    Esse projeto tem como objetivo demonstrar o aprendizado da stack necessária para o PROJETO ECOSOL DIGITAL, desenvolvido pela UFSC em parceria com o Ministério do Trabalho e a Cooperativa de Motoboys de Florianópolis, por meio da produção de uma tela de login e cadastro simples.

## TECNOLOGIAS UTILIZADAS
    Como solicitado, toda a stack foi utilizada:
        Back-end: Node.js, Nest.js, GraphQL, PostgreSQL, Redis Cache e TypeScript
        Front-end web: HTML, CSS, React.js e TypeScript
        Front-end mobile: Dart e Flutter
        Outros: Docker e Docker Compose

## PRÉ-REQUISITOS
    Você precisa desses programas instalados na sua máquina para conseguir rodar o projeto:
        - Node.js 20+
        - Flutter SDK
        - Git
        Se for usuário Linux: Docker + Docker Compose
        Se for usuário Mac/Windows: Docker Desktop

## COMO RODAR
    Como você já instalou o Docker no passo anterior, basta rodar no bash:
        docker-compose up --build

## ESTRUTURA DE PASTAS

```
login-toy-project/
├── back-end/
│   ├── src/
│   │   ├── users/
│   │   │   ├── dto/
│   │   │   ├── user.entity.ts
│   │   │   ├── users.module.ts
│   │   │   ├── users.resolver.ts
│   │   │   └── users.service.ts
│   │   ├── app.module.ts
|   |   ├── schema.qgl
│   │   └── main.ts
│   ├── Dockerfile
|   └── .env
├── front-end-web/
│   ├── src/
│   │   ├── Components/
│   │   ├── GraphQL/
│   │   └── App.tsx
│   ├── Dockerfile
|   └── .env
├── front-end-mobile/
│   ├── lib/
│   │   ├── pages/
│   │   ├── widgets/
│   │   └── graphql/
│   ├── Dockerfile
|   └── .env
├── .env
├── docker-compose.yml
└── README.md
```

## VARIÁVEIS DE AMBIENTE
    Crie um .env nas seguintes pastas seguindo os exemplos:
        - Raíz {
            DB_USER
            DB_PASSWORD
            DB_NAME
            DB_PORT
            REDIS_PORT
            FRONT_WEB_PORT
            FRONT_MOBILE_PORT
        }
        - Back-end {
            DB_HOST
            DB_PORT
            DB_USER
            DB_PASSWORD
            DB_NAME
        }
        - Front-end web {
            VITE_API_URL
        }
        - Front-end mobile {
            API_URL
        }

## FUNCIONALIDADES
    - Cadastrar usuários
        -- Checagem de enderço de e-mail válido: confere se está no formato "algo@algo.algo" e se já existe no DB
        -- Retorno de sucesso ou erro
    - Login de usuários
        -- Mensagem de erro ao tentar entrar com credenciais inválidas
        -- Em caso de êxito, vai para uma tela de boas-vindas
    
    - Segurança
        -- Senha é armazenada no Banco de Dados em Hash. Para autenticar o login, a senha fornecida pelo usuário de login é transformada em hash e só depois é comparada ao hash do banco de dados. Se os Hashes forem identicos, é dada as boas-vindas.

## AUTORIA
    - Feito por: Lara Souza da Silva
    - Data de início: 29/03/2026
    - Data de conclusão: 05/04/2026
    - GitHub: https://github.com/lara-souza-dev
