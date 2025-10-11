# EncurtaLink

EncurtaLink é uma aplicação web para encurtar URLs, gerenciar links e acompanhar estatísticas de acesso. O projeto foi desenvolvido em Ruby on Rails, utilizando PostgreSQL como banco de dados e Tailwind CSS para o front-end.

## Como a aplicação foi criada

### 1. Criação do projeto Rails

O projeto foi iniciado com o seguinte comando, já configurando o banco de dados PostgreSQL e Tailwind CSS para o front-end:

```sh
rails new EncurtaLink -d postgresql --css tailwind
```

### 2. Configuração do banco de dados

Após a criação do projeto, foi necessário criar o banco de dados:

```sh
rails db:create
```

### 3. Geração dos modelos principais

O modelo principal da aplicação é o `Link`, que armazena a URL original, o slug (para o link curto), o título e o número de visitas.

```sh
rails generate model Link original_url:string slug:string title:string visits:integer
rails db:migrate
```

### 4. Autenticação de usuários

A autenticação foi criada manualmente, gerando o modelo `User` e os controllers de sessão e cadastro:

```sh
rails generate model User name:string email_address:string password_digest:string
rails db:migrate
```

Foi utilizado o método `has_secure_password` no modelo `User` para autenticação.

### 5. Geração dos controllers e views

Controllers e views foram criados para gerenciar links, sessões (login/logout) e cadastro de usuários:

```sh
rails generate controller Links
rails generate controller Sessions
rails generate controller Users
```

### 6. Estilização com Tailwind CSS

O layout e as páginas foram estilizados utilizando classes utilitárias do Tailwind CSS, com foco em responsividade e tema escuro.

### 7. Rotas

As rotas foram configuradas para garantir que apenas usuários autenticados possam acessar o gerenciamento de links. O acesso à aplicação exige login.

## Como rodar o projeto

1. Instale as dependências:

   ```sh
   bundle install
   yarn install
   ```

2. Crie e migre o banco de dados:

   ```sh
   rails db:create
   rails db:migrate
   ```

3. Inicie o servidor Rails:

   ```sh
   bin/rails server
   ```

4. Acesse `http://localhost:3000` no navegador.

## Funcionalidades

- Cadastro e login de usuários
- Encurtamento de URLs
- Listagem e gerenciamento dos links criados
- Estatísticas de visitas por link
- Interface responsiva e tema escuro

## Estrutura de autenticação

A autenticação foi feita manualmente, sem uso de gems externas como Devise. O controle de sessão é realizado via `session[:user_id]`.

## Telas da aplicação

### Tela de Login

<img width="1902" height="913" alt="pag-04" src="https://github.com/user-attachments/assets/bc2355ea-de5c-4286-83ff-a9e247db9ab7" />

### Tela Principal (Meus Links)

<img width="1896" height="917" alt="pag-01" src="https://github.com/user-attachments/assets/f9823de7-9546-427a-9018-031bbb454fac" />

### Tela de Novo Link

<img width="1897" height="914" alt="pag-02" src="https://github.com/user-attachments/assets/622a9127-07be-4687-98d9-fa5a876efd08" />

### Tela de Visualizar/Editar Link

<img width="1900" height="916" alt="pag-03" src="https://github.com/user-attachments/assets/8141bda0-2a3c-41db-9ded-dbc82c178d69" />

## Observações

- O projeto utiliza PostgreSQL como banco de dados.
- O front-end é totalmente responsivo e utiliza Tailwind CSS.
- O acesso ao gerenciamento de links é restrito a usuários autenticados.

---

## Video funcional:

https://github.com/user-attachments/assets/d47cbe7f-6b39-40d8-b8a6-ac4d8cfde237




