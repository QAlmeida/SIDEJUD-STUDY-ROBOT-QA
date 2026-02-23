# /resources/config_variables.py
# Variáveis globais para o projeto SIDEJUD (ajuste conforme necessário).

BROWSER                 = "chromium"
BROWSER_TIMEOUT         = "40"
HEADLESS                = True
RESOLUTION_HEIGHT       = "768"
RESOLUTION_WIDTH        = "1366"
PIPELINE                = False            # True quando rodar no CI
MOBILE                  = False            # Projeto SIDEJUD é apenas Web
DEVICE_NAME             = "Desktop"
ENVIRONMENT             = "STG"            # STG | RLS
LANG                    = "pt"

# Banco de dados (opcional – preencha se for usar)
DB_API_MODULE_NAME      = ""               # ex.: 'psycopg2' (Postgres) ou 'pymssql'
DB_HOST                 = ""
DB_PORT                 = ""
DB_NAME                 = ""
DB_USER                 = ""
DB_PASSWORD             = ""

# URLs por ambiente (defina as reais do SIDEJUD)
SIDEJUD_URL = {
    "STG": "https://stg.seu-dominio-sidejud.example",
    "RLS": "https://rls.seu-dominio-sidejud.example"
}

def get_base_url(env: str) -> str:
    """Retorna a URL base para o ambiente informado (STG/RLS)."""
    env = (env or "STG").upper()
    return SIDEJUD_URL.get(env, SIDEJUD_URL["STG"])
