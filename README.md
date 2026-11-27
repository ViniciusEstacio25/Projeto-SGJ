SGJ — Sistema de Gerenciamento de Jogos

Projeto desenvolvido em Java Web (Servlets + JSP) e banco de dados MySQL, baseado na estrutura didática do Prof. Dr. Mário Popolin Neto.
Principais Funcionalidades

    Arquitetura Base: Roteamento centralizado (FrontController) e gerenciamento de conexões via ContextListener.

    Banco de Dados: Script MySQL incluso (sgj_jogos.sql) pronto para importação e geração de diagramas.

    Segurança: Sistema de Login/Logout com controle de sessões, cookies e senhas criptografadas em SHA-512.

    Telas e CRUDs: Gerenciamento completo de Usuários, Tipos de Usuário, Gêneros, Plataformas e Jogos.

    Interface e Validações: Menu dinâmico baseado no nível de acesso do usuário e formulários validados com Regex (no HTML e no Java).

    Tratamento de Erros: Páginas customizadas para erros de navegação (403, 404) e sistema de log para falhas.

Contas de Teste

    Administrador: ID 1 | Senha admin123 (Acesso total ao sistema)

    Operador de Catálogo: ID 2 | Senha jogos123 (Gerencia apenas a área de jogos)

    Visitante: ID 3 | Senha 1234 (Sem acesso aos módulos administrativos)