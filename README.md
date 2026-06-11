# 📦 Projeto: Monitor de Câmbio e Gestão de Cookies (Java Servlets, JSP & SQLite)

Este projeto académico foi desenvolvido no âmbito da unidade curricular de **Sistemas Web I (CBTSWE1)**, lecionada pelo professor Wellington Tuler Moraes, no Instituto Federal de Educação, Ciência e Tecnologia de São Paulo (IFSP) — Campus Cubatão. O objetivo central é implementar uma aplicação web de monitorização de taxas de câmbio que gira em torno da **manutenção de estado via HTTP Cookies**.

A aplicação materializa as diretrizes do tutorial da *LogicBig*, mas eleva a arquitetura ao integrar os dados das moedas num banco de dados relacional **SQLite**, abandonando a abordagem de dados fixos (hardcoded) e utilizando **Maven** para a gestão das dependências.

## 🎯 Objetivos

- **Gestão de Estado com Cookies:** Implementar operações completas no ciclo de vida de um Cookie (Criar, Ler e Expirar/Remover) para guardar a preferência de moeda do utilizador no seu navegador.
- **Padrão Page Controller:** Utilizar múltiplos Servlets dedicados (`ExchangeRatesServlet`, `AddExchangeRateCookieServlet`, `RemoveExchangeRateCookieServlet`) para tratar rotas e lógicas de negócio específicas.
- **Persistência Integrada:** Consumir as opções de moedas disponíveis dinamicamente através do SQLite, garantindo que o Cookie apenas armazena a chave de referência (`currencyCode`), enquanto os valores de câmbio atualizados provêm do banco de dados.
- **Injeção de Dependência:** Centralizar as configurações do banco de dados (`jdbcURL`) no descritor de implantação (`web.xml`) para facilitar a manutenção sem necessidade de recompilar o código Java.
- **Interface e UX:** Fornecer uma interface corporativa responsiva e um redirecionamento de segurança no `index.jsp` que protege a camada de visualização contra acessos sem carregamento prévio de dados.

## 🛠️ Ferramentas Utilizadas

- Java (Servlets / Jakarta EE)
- JSP (JavaServer Pages) e JSTL (`jstl-1.2.jar`) com Expression Language (EL)
- SQLite 3 & API JDBC (`sqlite-jdbc`)
- Eclipse IDE (Dynamic Web Project / Maven)
- HTML5, CSS3 Customizado e Bootstrap 5
- Apache Tomcat (Servidor Web)
- Apache Maven (Gestão de Build e Dependências)

## 🗄️ Estrutura de Dados (SQLite)

O repositório de dados (`exchange.db`) armazena as taxas na tabela `exchange_rate`. O sistema possui um mecanismo de *Seed* que injeta os dados (USD, EUR, GBP, JPY) de forma automática caso o banco esteja vazio.

| Atributo | Tipo no Java | Tipo no SQLite | Descrição |
| :--- | :--- | :--- | :--- |
| **id** | `int` | `INTEGER PRIMARY KEY` | Identificador numérico e único. |
| **currency_code** | `String` | `TEXT NOT NULL UNIQUE` | Código da moeda (Ex: USD, EUR). Utilizado como valor do Cookie. |
| **rate** | `float` | `REAL NOT NULL` | Taxa de câmbio aplicada. |

## 🗂️ Estrutura do Projeto

```text
📁 project-cookies/
├── 📁 project-cookies/
│   ├── 📁 WebContent/
│       ├── 📁 WEB-INF/
│       │   └── 📄 web.xml
│       ├── 📄 creditos.jsp
│       └── 📄 index.jsp
│   ├── 📁 src/br/com/ifsp/tp04
│       ├── 📄 ExchangeRate.java
│       ├── 📄 ExchangeRateDAO.java
│       ├── 📄 ExchangeRatesServlet.java
│       ├── 📄 AddExchangeRateCookieServlet.java
│       └── 📄 RemoveExchangeRateCookieServlet.java
|   ├── 📄 database.sql
|   └── 📄 pom.xml
└── 📄 .gitignore
└── 📄 README.md
```

## 🚀 Como Executar

1.  **Configuração do Ambiente (Eclipse):**
      - Clone este repositório para a sua máquina local.
      - Importe a pasta do projeto no Eclipse: `File > Import > Maven > Existing Maven Projects`.
      - Crie manualmente uma pasta chamada `sqlite` na raiz do seu disco local (Caminho exato: `C:/sqlite/`). O arquivo do banco de dados será gerado automaticamente lá.
      - Clique com o botão direito no projeto e selecione `Run As > Maven Install` para garantir que o driver do SQLite e o JSTL sejam baixados e empacotados.
      - Certifique-se de que o servidor Apache Tomcat (versão 9.x) está configurado na sua IDE.

2.  **Iniciando a Aplicação:**
      - Acesse a aba Servers, clique com o botão direito no seu Tomcat e selecione `Clean....`
      - Clique em `Start` para inicializar o servidor de aplicação.
      - Abra o navegador e acesse a raiz do projeto (ajustando a porta conforme a configuração local): `http://localhost:8080/project-cookies/`.

## 👨‍🏫 Autores

  - **Stiven Richardy Silva Rodrigues** Estudante de Análise e Desenvolvimento de Sistemas | IFSP — Campus Cubatão  
    [@Stiven-Richardy](https://github.com/Stiven-Richardy)

  - **Guilherme Mendes de Sousa** Estudante de Análise e Desenvolvimento de Sistemas | IFSP — Campus Cubatão  
    [@Guilh3rme-M3ndes](https://github.com/Guilh3rme-M3ndes)

## 📚 Referências

  - Tutorial Base (LogicBig Servlet Cookies): https://www.logicbig.com/tutorials/java-ee-tutorial/java-servlet/cookies.html
  - Driver SQLite JDBC (Maven Repository): https://mvnrepository.com/artifact/org.xerial/sqlite-jdbc
