grammar Python3;

start:
	next* statement_0 EOF;

next: 
    space* '\r'? '\n';

space : 
    ' ' | '\t';

statement_0:
    (if_statement_0 | while_statement_0 | for_statement_0 | var_assignment | var_operation)
    ((comment? next)+ comment? statement_0)?
    ;

comment:
    '#' [^\n]*? '\n'
    | '```' .*? '```';
    
var_assignment:
    VARIABLE space* '=' space* (equation | type)
    ;
    
var_operation:
    VARIABLE space* math_operator '=' space* (number|VARIABLE|equation)
    ;

if_statement_0:
    'if' space* equality space* ':' '\r'? '\n' statement_1
    (next+ elif_statement_0)*
    (next+ else_statement_0)?
    ;

elif_statement_0:
    'elif' space* equality space* ':' '\r'?'\n' statement_1;

else_statement_0:
    'else' space* ':' '\r'?'\n' statement_1;

while_statement_0:
    'while' space* equality space* ':' '\r'? '\n' statement_1;

for_statement_0:
    'for' space* VARIABLE space* (VARIABLE | range_statement) ':' '\r'? '\n' statement_1;

range_statement:
    'range(' (space* (number|VARIABLE) space* ',')? space* (number|VARIABLE) space* (',' space* (number|VARIABLE) space*)? ')';

statement_1:
    (if_statement_1 | while_statement_1 | for_statement_1 | '\t' var_assignment | '\t' var_operation)
    ((comment? next)+ comment? statement_1)?
    |   (if_statement_0 | while_statement_0 | for_statement_0 | var_assignment | var_operation)
        ((comment? next)+ comment? statement_0)?
    ;

if_statement_1:
    '\t' 'if' space* equality space* ':' '\r'? '\n' statement_2
    (next+ elif_statement_1)*
    (next+ else_statement_1)?
    ;

elif_statement_1:
    '\t' 'elif' space* equality space* ':' '\r'?'\n' statement_2;

else_statement_1:
    '\t' 'else' space* ':' '\r'?'\n' statement_2;

while_statement_1:
    '\t' 'while' space* equality space* ':' '\r'? '\n' statement_2;

for_statement_1:
    '\t' 'for' space* VARIABLE space* (VARIABLE | range_statement) ':' '\r'? '\n' statement_2;

statement_2:
    (if_statement_2 | while_statement_2 | for_statement_2 | '\t'{2} var_assignment | '\t'{2} var_operation)
    ((comment? next)+ comment? statement_2)?
    |   
    (if_statement_1 | while_statement_1 | for_statement_1 | '\t' var_assignment | '\t' var_operation)
    ((comment? next)+ comment? statement_1)?
    |   
    (if_statement_0 | while_statement_0 | for_statement_0 | var_assignment | var_operation)
    ((comment? next)+ comment? statement_0)?
    ;

if_statement_2:
    '\t'{2} 'if' space* equality space* ':' '\r'? '\n' statement_3
    (next+ elif_statement_2)*
    (next+ else_statement_2)?
    ;

elif_statement_2:
    '\t'{2} 'elif' space* equality space* ':' '\r'?'\n' statement_3;

else_statement_2:
    '\t'{2} 'else' space* ':' '\r'?'\n' statement_3;

while_statement_2:
    '\t'{2} 'while' space* equality space* ':' '\r'? '\n' statement_3;

for_statement_2:
    '\t'{2} 'for' space* VARIABLE space* (VARIABLE | range_statement) ':' '\r'? '\n' statement_3;

statement_3:
    ('\t'{3} var_assignment | '\t'{3} var_operation)
    ((comment? next)+ comment? statement_3)?
    |   
    (if_statement_2 | while_statement_2 | for_statement_2 | '\t'{2} var_assignment | '\t'{2} var_operation)
    ((comment? next)+ comment? statement_2)?
    |   
    (if_statement_1 | while_statement_1 | for_statement_1 | '\t' var_assignment | '\t' var_operation)
    ((comment? next)+ comment? statement_1)?
    |   
    (if_statement_0 | while_statement_0 | for_statement_0 | var_assignment | var_operation)
    ((comment? next)+ comment? statement_0)?
    ;

type: 
    VARIABLE
    | BOOLEAN
    | number
    | STRING
    | list
    | CHAR
    ;

equality: '('? 'not'? space* type space* (comp_operator space* type)? ')'? space* (('and' | 'or') space* equality)?;
    
equation: number (space* math_operator space* number)*;
    
number: ('+' | '-')? (INT | FLOAT)
| VARIABLE;

math_operator: ('+' | '-' | '*' | '/' | '%');

comp_operator: ('==' | '!=' | '<=' | '>=' | '<' | '>');

INT: ('0' | [1-9] [0-9_]*);

FLOAT: INT? '.' [0-9]*;

VARIABLE: [_a-zA-Z][_a-zA-Z0-9]*;

BOOLEAN: 'True' | 'False';

STRING: '"' ~["]* '"';

CHAR: '\'' ~[']* '\'';

list: '[' space* ']'
    | '[' space* type space* (',' space* type space*)* ']'
    ;
