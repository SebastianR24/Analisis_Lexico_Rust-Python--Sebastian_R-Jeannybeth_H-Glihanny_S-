lexer grammar MiniRust;

// --- Palabras Reservadas ---
FN      : 'fn';
LET     : 'let';
MUT     : 'mut';
IF      : 'if';
ELSE    : 'else';
WHILE   : 'while';
RETURN  : 'return';
PRINT   : 'println!';

// --- Tipos de Datos ---
TYPE_I32  : 'i32';
TYPE_BOOL : 'bool';

// --- Literales Booleanos ---
TRUE    : 'true';
FALSE   : 'false';

// --- Operadores y Puntuación ---
LPAREN  : '(';
RPAREN  : ')';
LBRACE  : '{';
RBRACE  : '}';
SEMI    : ';';
COLON   : ':';
ARROW   : '->';
COMMA   : ',';

PLUS    : '+';
MINUS   : '-';
MULT    : '*';
DIV     : '/';
ASSIGN  : '=';

EQ      : '==';
NEQ     : '!=';
LT      : '<';
GT      : '>';
LE      : '<=';
GE      : '>=';

// --- Identificadores y Literales ---
// Un ID empieza con letra o _ y sigue con alfanuméricos
ID      : [a-zA-Z_] [a-zA-Z0-9_]*;

// Un entero es una secuencia de dígitos
INT     : [0-9]+;

// --- Manejo de Espacios y Comentarios ---
// Ignorar comentarios de línea (comienzan con // hasta el fin de línea)
COMMENT : '//' ~[\r\n]* -> skip;

// Ignorar espacios en blanco (espacio, tabulador, nueva línea)
WS      : [ \t\r\n]+ -> skip;

// Cualquier carácter no reconocido (Manejo de errores básico)
ERR     : . ;