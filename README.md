# SIDEJUD – TEMPLATE ROBOT FRAMEWORK

Template para criar e manter o repositório de **automação de testes Web** do **SIDEJUD** usando **Robot Framework** com **Browser Library/Playwright**.  
Ambientes suportados: **STG** (Staging) e **RLS** (Release). Repositório alvo: **GitLab** (CI via `.gitlab-ci.yml`).

---

## Introdução


Este template organiza o projeto em camadas (**Page Object via Resources**), padroniza casos no formato **BDD em PT‑BR** (DADO/QUANDO/ENTÃO/E em MAIÚSCULAS) e fornece um pipeline simples para o GitLab.

**Módulos do menu lateral (escopo inicial):**
- Login (acesso e seleção de perfil)
- SECRETARIA DO JUIZO
- GESTÃO DE SUBCONTAS
- REMUNERAÇÃO
- DESTINAÇÃO DE ENTES
- RELATÓRIOS GERENCIAIS
- GESTÃO FINANCEIRA

---

## Dependências

- **Python 3.10+**
- **Node.js 18+** (necessário para o Playwright usado pela **Browser Library**)
- **Git**

> A Browser Library utiliza o Playwright. Os navegadores são baixados via `rfbrowser init` na instalação.

---

## Pré‑requisitos

O projeto espera o arquivo **`/resources/config_variables.py`** com variáveis **globais** do framework (browser, timeouts, URLs).  
**Exemplo (ajuste para o SIDEJUD):**

```python
# /resources/config_variables.py

BROWSER                 = "chromium"
BROWSER_TIMEOUT         = "40"
HEADLESS                = True
RESOLUTION_HEIGHT       = "768"
RESOLUTION_WIDTH        = "1366"
PIPELINE                = False          # True quando rodar no CI
MOBILE                  = False          # Projeto SIDEJUD é apenas Web
DEVICE_NAME             = "Desktop"
ENVIRONMENT             = "STG"          # STG | RLS
LANG                    = "pt"

# Banco de dados (opcional – preencha se for usar)
DB_API_MODULE_NAME      = ""             # ex.: 'psycopg2' (Postgres) ou 'pymssql'
DB_HOST                 = ""
DB_PORT                 = ""
DB_NAME                 = ""
DB_USER                 = ""
DB_PASSWORD             = ""

# URLs por ambiente (defina as reais do SIDEJUD)
SIDEJUD_URL = {
    "STG": "https://sidejud.stg.pdpj.jus.br/",
    "RLS": "https://sidejud-rls.stg.pdpj.jus.br/"
}
```

Além disso, use **arquivos `.env`** para variáveis sensíveis e parâmetros de execução.

---

## Arquivos `.env`

Crie um **`.env`** (ou `stg.env` / `rls.env`) com as chaves necessárias. **Não** faça commit de segredos.  
**Exemplo (`example.env`):**
```
SIDEJUD_ENV=STG
SIDEJUD_BASE_URL_STG=https://sidejud.stg.pdpj.jus.br/
SIDEJUD_BASE_URL_RLS=https://sidejud-rls.stg.pdpj.jus.br/
SIDEJUD_USER=
SIDEJUD_PASSWORD=
HEADLESS=1
PABOT_PROCESSES=4
ROBOT_TAGS=web

# (opcional) Banco de dados / integrações
DB_HOST=
DB_PORT=
DB_NAME=
DB_USER=
DB_PASSWORD=
```

---

## Instalação

> Dica: para carregar o `.env` facilmente, use os utilitários em `script/`:
>
> - Linux/macOS: `source script/load_env.sh`
> - Windows PowerShell: `. script\load_env.ps1`

> Execute os passos abaixo **sempre dentro** de um **ambiente virtual**.

**1) Criar ambiente virtual**
```bash
python -m venv venv
```

**2) Ativar o ambiente virtual**
- **Linux/macOS:**
  ```bash
  source venv/bin/activate
  ```
- **Windows (PowerShell):**
  ```powershell
  .\venv\Scripts\Activate.ps1
  ```

**3) Atualizar pip e instalar dependências**
```bash
python -m pip install --upgrade pip
pip install -r requirements.txt
```

**4) Inicializar a Browser Library (Playwright)**
```bash
rfbrowser init   # baixa/atualiza os navegadores
```

**5) Carregar variáveis de ambiente para a sessão atual**
- **Linux/macOS:**
  ```bash
  set -a && source .env && set +a
  ```
- **Windows (PowerShell):**
  ```powershell
  Get-Content .\.env | ? {$_ -and $_ -notmatch '^\s*#'} | % {
    $n,$v = $_ -split '=',2; $Env:$n = $v
  }
  ```

> Garanta que o venv esteja **sempre ativo** quando rodar os testes.

---

## Uso

**Execução simples (STG):**
```bash
robot -d reports --variable ENV:STG tests
```

**Ambiente RLS:**
```bash
robot -d reports --variable ENV:RLS tests
```

**Por tags (ex.: smoke):**
```bash
robot -d reports -i smoke --variable ENV:STG tests
```

**Paralelo com Pabot:**
```bash
pabot --processes 4 -d reports -i web --variable ENV:STG tests
```

**Convenções BDD (PT‑BR):**
- Títulos: `CTxx – <Título> (tentativa N, dia D – HHh)`
- Passos: **DADO QUE**, **QUANDO**, **ENTÃO**, **E** (MAIÚSCULAS)

---

## Comentários

**Arquitetura (Page Object via Resources):**
```
*.locators.resource   # seletores estáveis (prefira data-testid/role/text)
*.page.resource       # ações de página
*.keywords.resource   # fluxos de negócio
tests/...             # suites (.robot) com CTs (smoke/regressão)
```

**Qualidade (lint com Robocop):**
```bash
robocop resources tests
```

**CI (GitLab):**
- `.gitlab-ci.yml` com stages `lint` e `test` e artefatos em `reports/`.
- Variáveis no pipeline: `SIDEJUD_ENV`, `ROBOT_TAGS`, `PABOT_PROCESSES`, `HEADLESS` (usar **Variáveis Protegidas**).
- Não commitar segredos.

**Projeto base de keywords (se aplicável):**
```robot
Resource    robotframework_orbia_lib/keywords/Common.robot
Resource    robotframework_orbia_lib/keywords/PRW/DataBase.robot
```

---

## Notas Finais

- Ajuste `config_variables.py` e `.env` com as **URLs reais** do SIDEJUD e usuários de teste.
- Priorize `data-testid`/role/text para seletores.
- Use **HEADLESS=1** no CI.

---

## Estrutura do Projeto

```
sidejud-robot/
├─ .gitlab-ci.yml
├─ .gitignore
├─ .robocop.ini
├─ .env.example
├─ README.md
├─ requirements.txt
├─ script/
│  ├─ load_env.sh            # carrega .env no Linux/macOS (para a sessão atual)
│  └─ load_env.ps1           # carrega .env no Windows PowerShell (para a sessão atual)
├─ resources/
│  ├─ config_variables.py     # variáveis globais (browser/tempo/URLs/DB)
│  ├─ config/
│  │  └─ environments.resource
│  ├─ files/
│  │  └─ i18n/pt.json
│  └─ keywords/
│     ├─ Common/
│     │  ├─ Browser.resource
│     │  └─ Utils.resource
│     ├─ Login/
│     │  ├─ Login.locators.resource
│     │  ├─ Login.page.resource
│     │  └─ Login.keywords.resource
│     ├─ Secretaria_do_Juizo/       (stub)
│     ├─ Gestao_de_Subcontas/       (stub)
│     ├─ Remuneracao/               (stub)
│     ├─ Destinacao_de_Entes/       (stub)
│     ├─ Relatorios_Gerenciais/     (stub)
│     └─ Gestao_Financeira/         (stub)
└─ tests/
   └─ SIDEJUD/web/Login/
      ├─ __init__.robot
      └─ CT01_Login_sucesso.robot
```

**Camadas (Page Object via Resources):**
- `*.locators.resource` → seletores estáveis (prefira `data-testid`/role/text)
- `*.page.resource` → ações de página
- `*.keywords.resource` → fluxos de negócio
- `tests/` → suítes `.robot` (smoke/regressão) com CTs no padrão BDD PT-BR
