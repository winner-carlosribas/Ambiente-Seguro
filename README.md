# Ambiente virtual seguro (PHP + vibecode)

Contêiner Docker no Mac com PHP 8.2.35 e Composer, para testar vibecode no VS Code com Cline e DeepSeek, sem montar pastas do Mac.

## Requisitos

- Docker Desktop instalado e aberto
- VS Code com a extensão **Dev Containers**
- Chave de API do DeepSeek (de teste)

## Arquivos

| Arquivo | Função |
|---|---|
| `Dockerfile` | Imagem com PHP, Composer, git, unzip e usuário sem root |
| `compose.yaml` | Volumes, limites e restrições de segurança |
| `up.sh` | Sobe o contêiner e mostra as versões |

## Subir o ambiente

    chmod +x up.sh    # só na primeira vez
    ./up.sh

## Conectar o VS Code

1. Nas configurações, desligue `dev.containers.copyGitConfig` e defina `dev.containers.gitCredentialHelperConfigLocation` como `none`.
2. No terminal do Mac, rode `ssh-add -D` (remove as chaves carregadas no agente SSH).
3. `Cmd+Shift+P` > **Dev Containers: Attach to Running Container** > `sandbox-php`.
4. Abra a pasta `/app`.

Para conferir se está dentro do contêiner, rode no terminal do VS Code `cat /etc/os-release`. Deve aparecer Debian.

## Configurar o Cline

Instale a extensão **Cline** (`saoudrizwan.claude-dev`) dentro do contêiner e preencha:

| Campo | Valor |
|---|---|
| API Provider | OpenAI Compatible |
| Base URL | `https://api.deepseek.com` |
| API Key | sua chave |
| Model ID | `deepseek-flash` ou `deepseek-v4-pro` |

## Codificação ISO-8859-1

Crie `/app/.vscode/settings.json`:

    {
      "files.encoding": "iso88591",
      "files.autoGuessEncoding": false,
      "[json]": { "files.encoding": "utf8" }
    }

- O PHP usa `default_charset = "ISO-8859-1"` (definido no `Dockerfile`).
- `compose.yaml` e `Dockerfile` devem ficar sem acentos.
- `composer.json` deve ficar em UTF-8.
- Peça ao Cline para manter ISO-8859-1 e confira os acentos.

## Comandos úteis

| Ação | Comando |
|---|---|
| Parar | `docker compose stop` |
| Abrir terminal | `docker compose exec php bash` |
| Ver logs | `docker compose logs php` |
| Remover o contêiner (mantém o código) | `docker compose down` |
| **Apagar tudo, inclusive o código** | `docker compose down -v` |
| Copiar o código para o Mac | `docker compose cp php:/app ./copia-app` |

Revise o código copiado antes de executá-lo no Mac.

## Segurança

- Não monte pastas do Mac nem `/var/run/docker.sock`, e não use `privileged: true`.
- O contêiner tem acesso à internet e pode alcançar a rede local e serviços do Mac. O isolamento não é total.
- O VS Code conectado cria uma ponte com o Mac. Para isolamento máximo, use uma máquina virtual.
- Deixe o **Auto-approve** do Cline desligado para comandos.
- Nunca coloque a chave no chat, no código ou no Git. Revogue-a ao terminar os testes.
- O código é enviado ao DeepSeek. Use apenas código e dados de teste.
- O PHP 8.2 deixa de receber correções de segurança em 31/12/2026.

## Problemas comuns

| Erro | Solução |
|---|---|
| `yaml: invalid trailing UTF-8 octet` | Há acentos em ISO-8859-1 no `compose.yaml`. Localize com `LC_ALL=C grep -n '[^[:print:][:space:]]' compose.yaml` |
| `Docker não está rodando` | Abra o Docker Desktop |
| `permission denied: ./up.sh` | `chmod +x up.sh` |
