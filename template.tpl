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
  "displayName": "Castnexo Priority Selection",
  "description": "Returns the first filled-in variable from a priority list. If the first one is empty, it checks the next ones until it finds a valid value. Returns an empty string when none of them is filled in.",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "LABEL",
    "name": "label1",
    "displayName": "Add your variables below in order of priority. The first filled-in variable is returned."
  },
  {
    "type": "SIMPLE_TABLE",
    "name": "simpleTable1",
    "displayName": "",
    "simpleTableColumns": [
      {
        "defaultValue": "",
        "displayName": "Variable",
        "name": "valor",
        "type": "TEXT"
      }
    ]
  },
  {
    "type": "CHECKBOX",
    "name": "check",
    "checkboxText": "Enabled",
    "simpleValueType": true,
    "displayName": "Convert to lowercase and remove accents"
  },
  {
    "type": "CHECKBOX",
    "name": "checkEspaco",
    "checkboxText": "Enabled",
    "simpleValueType": true,
    "displayName": "Remove whitespace"
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

function isValidValue(value) {
  if (typeof value === "string") {
    var trimmed = value.trim();
    if (trimmed === "" || trimmed === "null" || trimmed === "undefined") return false;
    if (trimmed.indexOf("*") > -1) return false; // skip masked values
    return true;
  }
  if (typeof value === "number") {
    return value === value; // filters out NaN
  }
  return false;
}

function removeAccents(text) {
  var map = {
    "\u00E1":"a","\u00E0":"a","\u00E2":"a","\u00E3":"a","\u00E4":"a",
    "\u00E9":"e","\u00E8":"e","\u00EA":"e","\u00EB":"e",
    "\u00ED":"i","\u00EC":"i","\u00EE":"i","\u00EF":"i",
    "\u00F3":"o","\u00F2":"o","\u00F4":"o","\u00F5":"o","\u00F6":"o",
    "\u00FA":"u","\u00F9":"u","\u00FB":"u","\u00FC":"u",
    "\u00E7":"c","\u00F1":"n"
  };
  var normalized = "";
  for (var i = 0; i < text.length; i++) {
    var c = ("" + text[i]).toLowerCase();
    normalized += map[c] ? map[c] : c;
  }
  return normalized;
}

function removeWhitespace(text) {
  var result = "";
  for (var i = 0; i < text.length; i++) {
    var c = text[i];
    if (c !== " " && c !== "\t" && c !== "\n" && c !== "\r") {
      result += c;
    }
  }
  return result;
}

// Read the template options
var lowercaseEnabled = !!data.check;
var whitespaceEnabled = !!data.checkEspaco;
var rows = data.simpleTable1 ? data.simpleTable1 : [];
var values = [];

// Process each row
for (var i = 0; i < rows.length; i++) {
  var row = rows[i];
  if (!row) continue;

  var value = row.valor;
  if (isValidValue(value)) {
    if (lowercaseEnabled && typeof value === "string") {
      value = removeAccents(value.trim().toLowerCase());
    }
    if (whitespaceEnabled && typeof value === "string") {
      value = removeWhitespace(value);
    }
    values.push(value);
  }
}

// Return the first valid value
if (values.length > 0) {
  return values[0];
} else {
  return "";
}

// Developed by Vinicius Castilho - castnexo.com.br


___TESTS___

scenarios:
- name: Returns the first filled-in variable
  code: |-
    const mockData = {
      simpleTable1: [{valor: 'first'}, {valor: 'second'}],
      check: false,
      checkEspaco: false
    };
    assertThat(runCode(mockData)).isEqualTo('first');
- name: Skips empty values and returns the first valid one
  code: |-
    const mockData = {
      simpleTable1: [{valor: ''}, {valor: '   '}, {valor: 'third'}],
      check: false,
      checkEspaco: false
    };
    assertThat(runCode(mockData)).isEqualTo('third');
- name: Returns an empty string when none is filled in
  code: |-
    const mockData = {
      simpleTable1: [{valor: ''}, {valor: 'null'}, {valor: 'undefined'}],
      check: false,
      checkEspaco: false
    };
    assertThat(runCode(mockData)).isEqualTo('');
- name: Skips masked values and returns the next valid one
  code: |-
    const mockData = {
      simpleTable1: [{valor: '+5511*******99'}, {valor: 'V***us'}, {valor: 'clean value'}],
      check: false,
      checkEspaco: false
    };
    assertThat(runCode(mockData)).isEqualTo('clean value');
- name: Returns an empty string when all values are masked
  code: |-
    const mockData = {
      simpleTable1: [{valor: '+5511*******99'}, {valor: 'V***us'}],
      check: false,
      checkEspaco: false
    };
    assertThat(runCode(mockData)).isEqualTo('');
- name: Converts to lowercase and removes accents when enabled
  code: |-
    const mockData = {
      simpleTable1: [{valor: 'SÃO PAULO'}],
      check: true,
      checkEspaco: false
    };
    assertThat(runCode(mockData)).isEqualTo('sao paulo');
- name: Removes whitespace when enabled
  code: |-
    const mockData = {
      simpleTable1: [{valor: ' a b c '}],
      check: false,
      checkEspaco: true
    };
    assertThat(runCode(mockData)).isEqualTo('abc');
- name: Accepts the number zero as a valid value
  code: |-
    const mockData = {
      simpleTable1: [{valor: 0}],
      check: false,
      checkEspaco: false
    };
    assertThat(runCode(mockData)).isEqualTo(0);


___NOTES___

Created on 05/02/2025, 12:07:19


