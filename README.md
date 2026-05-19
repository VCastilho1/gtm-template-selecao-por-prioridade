# Seleção por Prioridade — Variável do Google Tag Manager

Variável (Custom Template) para **Google Tag Manager Web** que retorna o
**primeiro valor preenchido** de uma lista de variáveis ordenada por
prioridade. Se a primeira estiver vazia, verifica as próximas até encontrar
um valor válido — garantindo sempre um retorno consistente.

## Para que serve

Cenário comum de quem trabalha com tracking: o mesmo dado pode chegar por
fontes diferentes (dataLayer, cookie, parâmetro de URL, DOM) e nem sempre
todas estão preenchidas. Em vez de encadear variáveis com lógica manual,
esta variável recebe a lista em ordem de prioridade e devolve a primeira
válida.

Exemplo: `dataLayer.email` → `cookie de e-mail` → `campo do formulário`.
Retorna a primeira que tiver valor.

## Configuração

| Campo | Descrição |
|-------|-----------|
| Lista de variáveis | Tabela com as variáveis em ordem de prioridade. A primeira preenchida é a utilizada. |
| Converter para minúsculo e retirar acento | Quando ativado, normaliza o texto para minúsculo e remove acentos. |
| Retirar espaços | Quando ativado, remove espaços, tabulações e quebras de linha. |

Um valor é considerado preenchido quando não é vazio, `null`, `undefined`
ou `NaN`.

## Permissões

Nenhuma. A variável não acessa cookies, não injeta scripts e não realiza
requisições.

## Licença

Apache License 2.0 — ver [LICENSE](LICENSE).

## Autor

Desenvolvido por Vinicius Castilho — [castnexo.com.br](https://castnexo.com.br)
