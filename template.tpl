___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "MACRO",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "Seleção por Prioridade",
  "description": "Este modelo retorna a primeira variável preenchida em uma lista de prioridades. Se a primeira estiver vazia, verifica as próximas até encontrar um valor válido, garantindo sempre um retorno válido",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "LABEL",
    "name": "label1",
    "displayName": "Insira abaixo, em ordem de prioridade, as variáveis desejadas. A primeira variável preenchida será utilizada."
  },
  {
    "type": "SIMPLE_TABLE",
    "name": "simpleTable1",
    "displayName": "",
    "simpleTableColumns": [
      {
        "defaultValue": "",
        "displayName": "Variável",
        "name": "valor",
        "type": "TEXT"
      }
    ]
  },
  {
    "type": "CHECKBOX",
    "name": "check",
    "checkboxText": "Ativado",
    "simpleValueType": true,
    "displayName": "Converter para minúsculo e retirar acento"
  },
  {
    "type": "CHECKBOX",
    "name": "checkEspaco",
    "checkboxText": "Ativado",
    "simpleValueType": true,
    "displayName": "Retirar espaços"
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

function valorValido(valor) {
  if (typeof valor === "string") {
    return valor.trim() !== "" && valor !== "null" && valor !== "undefined";
  }
  if (typeof valor === "number") {
    return valor === valor; // filtra NaN
  }
  return false;
}

function removerAcentos(texto) {
  var mapa = {
    "\u00E1":"a","\u00E0":"a","\u00E2":"a","\u00E3":"a","\u00E4":"a",
    "\u00E9":"e","\u00E8":"e","\u00EA":"e","\u00EB":"e",
    "\u00ED":"i","\u00EC":"i","\u00EE":"i","\u00EF":"i",
    "\u00F3":"o","\u00F2":"o","\u00F4":"o","\u00F5":"o","\u00F6":"o",
    "\u00FA":"u","\u00F9":"u","\u00FB":"u","\u00FC":"u",
    "\u00E7":"c","\u00F1":"n"
  };
  var textoNormal = "";
  for (var i = 0; i < texto.length; i++) {
    var c = ("" + texto[i]).toLowerCase();
    textoNormal += mapa[c] ? mapa[c] : c;
  }
  return textoNormal;
}

function removerEspacos(texto) {
  var resultado = "";
  for (var i = 0; i < texto.length; i++) {
    var c = texto[i];
    if (c !== " " && c !== "\t" && c !== "\n" && c !== "\r") {
      resultado += c;
    }
  }
  return resultado;
}

// ✅ Lê as opções do modelo
var checkMinusculo = !!data.check;
var checkEspaco = !!data.checkEspaco;
var origem = data.simpleTable1 ? data.simpleTable1 : [];
var valores = [];

// ✅ Processa cada linha
for (var i = 0; i < origem.length; i++) {
  var linha = origem[i];
  if (!linha) continue;

  var valor = linha.valor;
  if (valorValido(valor)) {
    if (checkMinusculo && typeof valor === "string") {
      valor = removerAcentos(valor.trim().toLowerCase());
    }
    if (checkEspaco && typeof valor === "string") {
      valor = removerEspacos(valor);
    }
    valores.push(valor);
  }
}

// ✅ Retorna o primeiro valor válido
if (valores.length > 0) {
  return valores[0];
} else {
  return "";
}

// Desenvolvido por Vinicius Castilho - castnexo.com.br


___TESTS___

scenarios:
- name: Retorna a primeira variável preenchida
  code: |-
    const mockData = {
      simpleTable1: [{valor: 'primeiro'}, {valor: 'segundo'}],
      check: false,
      checkEspaco: false
    };
    assertThat(runCode(mockData)).isEqualTo('primeiro');
- name: Pula vazias e retorna a primeira válida
  code: |-
    const mockData = {
      simpleTable1: [{valor: ''}, {valor: '   '}, {valor: 'terceiro'}],
      check: false,
      checkEspaco: false
    };
    assertThat(runCode(mockData)).isEqualTo('terceiro');
- name: Retorna string vazia quando nenhuma está preenchida
  code: |-
    const mockData = {
      simpleTable1: [{valor: ''}, {valor: 'null'}, {valor: 'undefined'}],
      check: false,
      checkEspaco: false
    };
    assertThat(runCode(mockData)).isEqualTo('');
- name: Converte para minúsculo e remove acentos quando ativado
  code: |-
    const mockData = {
      simpleTable1: [{valor: 'SÃO PAULO'}],
      check: true,
      checkEspaco: false
    };
    assertThat(runCode(mockData)).isEqualTo('sao paulo');
- name: Remove espaços quando ativado
  code: |-
    const mockData = {
      simpleTable1: [{valor: ' a b c '}],
      check: false,
      checkEspaco: true
    };
    assertThat(runCode(mockData)).isEqualTo('abc');
- name: Aceita o número zero como valor válido
  code: |-
    const mockData = {
      simpleTable1: [{valor: 0}],
      check: false,
      checkEspaco: false
    };
    assertThat(runCode(mockData)).isEqualTo(0);


___NOTES___

Created on 05/02/2025, 12:07:19


